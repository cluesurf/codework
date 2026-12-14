#define _POSIX_C_SOURCE 200809L

#include <inttypes.h>
#include <math.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static size_t clamp_size(long long v, long long lo, long long hi) {
    if (v < lo) return (size_t)lo;
    if (v > hi) return (size_t)hi;
    return (size_t)v;
}

static uint8_t *read_all_bytes(const char *path, size_t *out_len) {
    FILE *fp = fopen(path, "rb");
    if (!fp) {
        fprintf(stderr, "Failed to open %s\n", path);
        exit(1);
    }
    if (fseek(fp, 0, SEEK_END) != 0) {
        fclose(fp);
        exit(1);
    }
    long sz = ftell(fp);
    if (sz < 0) {
        fclose(fp);
        exit(1);
    }
    rewind(fp);
    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf) {
        fclose(fp);
        exit(1);
    }
    if (fread(buf, 1, (size_t)sz, fp) != (size_t)sz) {
        free(buf);
        fclose(fp);
        exit(1);
    }
    fclose(fp);
    *out_len = (size_t)sz;
    return buf;
}

static void parse_p6_header(
    const uint8_t *buf,
    size_t len,
    size_t *out_w,
    size_t *out_h,
    size_t *out_offset
) {
    size_t i = 0;
    char tokens[4][64];
    int tok_count = 0;

    while (tok_count < 4 && i < len) {
        while (i < len && (buf[i] == ' ' || buf[i] == '\t' || buf[i] == '\n' || buf[i] == '\r')) {
            i++;
        }
        if (i < len && buf[i] == '#') {
            while (i < len && buf[i] != '\n') {
                i++;
            }
            continue;
        }
        size_t start = i;
        while (i < len && buf[i] != ' ' && buf[i] != '\t' && buf[i] != '\n' && buf[i] != '\r' && buf[i] != '#') {
            i++;
        }
        if (i > start) {
            size_t tlen = i - start;
            if (tlen >= sizeof(tokens[0])) {
                tlen = sizeof(tokens[0]) - 1;
            }
            memcpy(tokens[tok_count], buf + start, tlen);
            tokens[tok_count][tlen] = '\0';
            tok_count++;
        }
    }

    if (tok_count < 4 || strcmp(tokens[0], "P6") != 0 || strtol(tokens[3], NULL, 10) != 255) {
        fprintf(stderr, "Invalid P6 PPM header\n");
        exit(1);
    }

    *out_w = (size_t)strtoull(tokens[1], NULL, 10);
    *out_h = (size_t)strtoull(tokens[2], NULL, 10);
    *out_offset = i + 1;
}

typedef struct {
    const double *src;
    double *dst;
    size_t in_w;
    size_t in_h;
    size_t out_w;
    size_t out_h;
    size_t y_start;
    size_t y_end;
    double local_min;
    double local_max;
} StageTask;

static void *resize_worker(void *arg) {
    StageTask *t = (StageTask *)arg;
    for (size_t dy = t->y_start; dy < t->y_end; dy++) {
        double sy = t->out_h > 1 ? ((double)dy * (double)(t->in_h - 1)) / (double)(t->out_h - 1) : 0.0;
        size_t y0 = (size_t)floor(sy);
        size_t y1 = y0 + 1 < t->in_h ? y0 + 1 : t->in_h - 1;
        double fy = sy - (double)y0;
        double *row_out = t->dst + dy * t->out_w;
        for (size_t dx = 0; dx < t->out_w; dx++) {
            double sx = t->out_w > 1 ? ((double)dx * (double)(t->in_w - 1)) / (double)(t->out_w - 1) : 0.0;
            size_t x0 = (size_t)floor(sx);
            size_t x1 = x0 + 1 < t->in_w ? x0 + 1 : t->in_w - 1;
            double fx = sx - (double)x0;
            double v00 = t->src[y0 * t->in_w + x0];
            double v10 = t->src[y0 * t->in_w + x1];
            double v01 = t->src[y1 * t->in_w + x0];
            double v11 = t->src[y1 * t->in_w + x1];
            row_out[dx] = (1.0 - fx) * (1.0 - fy) * v00
                + fx * (1.0 - fy) * v10
                + (1.0 - fx) * fy * v01
                + fx * fy * v11;
        }
    }
    return NULL;
}

static void *blur_worker(void *arg) {
    static const double weights[5] = {1.0, 4.0, 6.0, 4.0, 1.0};
    StageTask *t = (StageTask *)arg;
    long long max_x = (long long)t->out_w - 1;
    long long max_y = (long long)t->out_h - 1;

    for (size_t y = t->y_start; y < t->y_end; y++) {
        double *row_out = t->dst + y * t->out_w;
        for (size_t x = 0; x < t->out_w; x++) {
            double acc = 0.0;
            for (long long ky = -2; ky <= 2; ky++) {
                size_t sy = clamp_size((long long)y + ky, 0, max_y);
                double wy = weights[ky + 2];
                const double *src_row = t->src + sy * t->out_w;
                for (long long kx = -2; kx <= 2; kx++) {
                    size_t sx = clamp_size((long long)x + kx, 0, max_x);
                    acc += src_row[sx] * wy * weights[kx + 2];
                }
            }
            row_out[x] = acc / 256.0;
        }
    }
    return NULL;
}

static void *sobel_worker(void *arg) {
    StageTask *t = (StageTask *)arg;
    long long max_x = (long long)t->out_w - 1;
    long long max_y = (long long)t->out_h - 1;
    double local_min = INFINITY;
    double local_max = -INFINITY;

    for (size_t y = t->y_start; y < t->y_end; y++) {
        size_t ym1 = clamp_size((long long)y - 1, 0, max_y) * t->out_w;
        size_t y0 = y * t->out_w;
        size_t yp1 = clamp_size((long long)y + 1, 0, max_y) * t->out_w;
        double *row_out = t->dst + y0;
        for (size_t x = 0; x < t->out_w; x++) {
            size_t xm1 = clamp_size((long long)x - 1, 0, max_x);
            size_t xp1 = clamp_size((long long)x + 1, 0, max_x);
            double gx = -t->src[ym1 + xm1] + t->src[ym1 + xp1]
                - 2.0 * t->src[y0 + xm1] + 2.0 * t->src[y0 + xp1]
                - t->src[yp1 + xm1] + t->src[yp1 + xp1];
            double gy = -t->src[ym1 + xm1] - 2.0 * t->src[ym1 + x] - t->src[ym1 + xp1]
                + t->src[yp1 + xm1] + 2.0 * t->src[yp1 + x] + t->src[yp1 + xp1];
            double mag = hypot(gx, gy);
            row_out[x] = mag;
            if (mag < local_min) local_min = mag;
            if (mag > local_max) local_max = mag;
        }
    }
    t->local_min = local_min;
    t->local_max = local_max;
    return NULL;
}

static void run_stage(
    void *(*fn)(void *),
    StageTask *tasks,
    size_t thread_count
) {
    if (thread_count <= 1) {
        fn(&tasks[0]);
        return;
    }
    pthread_t *threads = (pthread_t *)malloc(thread_count * sizeof(pthread_t));
    if (!threads) {
        exit(1);
    }
    for (size_t i = 0; i < thread_count; i++) {
        pthread_create(&threads[i], NULL, fn, &tasks[i]);
    }
    for (size_t i = 0; i < thread_count; i++) {
        pthread_join(threads[i], NULL);
    }
    free(threads);
}

int main(int argc, char **argv) {
    if (argc < 5) {
        fprintf(stderr, "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n");
        return 1;
    }

    const char *input_path = argv[1];
    const char *output_path = argv[2];
    size_t out_w = (size_t)strtoull(argv[3], NULL, 10);
    size_t out_h = (size_t)strtoull(argv[4], NULL, 10);
    size_t workers = 1;
    if (argc > 5) {
        long w = strtol(argv[5], NULL, 10);
        workers = w > 1 ? (size_t)w : 1;
    }
    if (out_w == 0 || out_h == 0) {
        fprintf(stderr, "Invalid output dimensions\n");
        return 1;
    }

    size_t raw_len = 0;
    uint8_t *raw = read_all_bytes(input_path, &raw_len);

    size_t in_w = 0, in_h = 0, offset = 0;
    parse_p6_header(raw, raw_len, &in_w, &in_h, &offset);
    size_t in_count = in_w * in_h;
    if (raw_len < offset + in_count * 3) {
        fprintf(stderr, "Truncated P6 pixel payload\n");
        free(raw);
        return 1;
    }

    double *gray = (double *)malloc(in_count * sizeof(double));
    size_t out_count = out_w * out_h;
    double *resized = (double *)malloc(out_count * sizeof(double));
    double *blurred = (double *)malloc(out_count * sizeof(double));
    double *edges = (double *)malloc(out_count * sizeof(double));
    uint8_t *pixels = (uint8_t *)malloc(out_count);
    if (!gray || !resized || !blurred || !edges || !pixels) {
        fprintf(stderr, "Allocation failed\n");
        free(raw);
        free(gray);
        free(resized);
        free(blurred);
        free(edges);
        free(pixels);
        return 1;
    }

    for (size_t i = 0; i < in_count; i++) {
        size_t p = offset + i * 3;
        gray[i] = 0.299 * (double)raw[p] + 0.587 * (double)raw[p + 1] + 0.114 * (double)raw[p + 2];
    }
    free(raw);

    size_t thread_count = workers < out_h ? workers : out_h;
    if (thread_count < 1) {
        thread_count = 1;
    }
    StageTask *tasks = (StageTask *)calloc(thread_count, sizeof(StageTask));
    if (!tasks) {
        exit(1);
    }

    size_t rows_per_chunk = (out_h + thread_count - 1) / thread_count;
    size_t active_tasks = 0;
    for (size_t i = 0; i < thread_count; i++) {
        size_t y_start = i * rows_per_chunk;
        if (y_start >= out_h) {
            break;
        }
        size_t y_end = y_start + rows_per_chunk;
        if (y_end > out_h) {
            y_end = out_h;
        }
        tasks[active_tasks].in_w = in_w;
        tasks[active_tasks].in_h = in_h;
        tasks[active_tasks].out_w = out_w;
        tasks[active_tasks].out_h = out_h;
        tasks[active_tasks].y_start = y_start;
        tasks[active_tasks].y_end = y_end;
        active_tasks++;
    }

    for (size_t i = 0; i < active_tasks; i++) {
        tasks[i].src = gray;
        tasks[i].dst = resized;
    }
    run_stage(resize_worker, tasks, active_tasks);

    for (size_t i = 0; i < active_tasks; i++) {
        tasks[i].src = resized;
        tasks[i].dst = blurred;
    }
    run_stage(blur_worker, tasks, active_tasks);

    for (size_t i = 0; i < active_tasks; i++) {
        tasks[i].src = blurred;
        tasks[i].dst = edges;
        tasks[i].local_min = INFINITY;
        tasks[i].local_max = -INFINITY;
    }
    run_stage(sobel_worker, tasks, active_tasks);

    double min_v = INFINITY;
    double max_v = -INFINITY;
    for (size_t i = 0; i < active_tasks; i++) {
        if (tasks[i].local_min < min_v) min_v = tasks[i].local_min;
        if (tasks[i].local_max > max_v) max_v = tasks[i].local_max;
    }

    double span = max_v - min_v;
    uint8_t min_byte = 255;
    uint8_t max_byte = 0;
    uint64_t sum = 0;

    for (size_t i = 0; i < out_count; i++) {
        uint8_t val = 0;
        if (span >= 1e-12) {
            double scaled = floor(((edges[i] - min_v) * 255.0) / span + 0.5);
            if (scaled < 0.0) {
                val = 0;
            } else if (scaled > 255.0) {
                val = 255;
            } else {
                val = (uint8_t)scaled;
            }
        }
        pixels[i] = val;
        if (val < min_byte) min_byte = val;
        if (val > max_byte) max_byte = val;
        sum += (uint64_t)val;
    }

    FILE *out_fp = fopen(output_path, "wb");
    if (!out_fp) {
        fprintf(stderr, "Failed to open %s for writing\n", output_path);
        free(tasks);
        free(gray);
        free(resized);
        free(blurred);
        free(edges);
        free(pixels);
        return 1;
    }
    fprintf(out_fp, "P5\n%zu %zu\n255\n", out_w, out_h);
    fwrite(pixels, 1, out_count, out_fp);
    fclose(out_fp);

    double mean = (double)sum / (double)out_count;
    printf(
        "dimensions %zux%zu min %u max %u mean %.4f sum %" PRIu64 "\n",
        out_w,
        out_h,
        (unsigned)min_byte,
        (unsigned)max_byte,
        mean,
        sum
    );

    free(tasks);
    free(gray);
    free(resized);
    free(blurred);
    free(edges);
    free(pixels);
    return 0;
}
