#include "code.c"
#include <inttypes.h>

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

    ProcessedImage result;
    if (process_image(raw, raw_len, out_w, out_h, workers, &result) != 0) {
        free(raw);
        return 1;
    }
    free(raw);

    FILE *out_fp = fopen(output_path, "wb");
    if (!out_fp) {
        fprintf(stderr, "Failed to open %s for writing\n", output_path);
        free(result.pixels);
        return 1;
    }
    fprintf(out_fp, "P5\n%zu %zu\n255\n", result.width, result.height);
    fwrite(result.pixels, 1, result.width * result.height, out_fp);
    fclose(out_fp);

    printf(
        "dimensions %zux%zu min %u max %u mean %.4f sum %" PRIu64 "\n",
        result.width,
        result.height,
        (unsigned)result.min_byte,
        (unsigned)result.max_byte,
        result.mean,
        result.sum
    );

    free(result.pixels);
    return 0;
}
