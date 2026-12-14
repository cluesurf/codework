#import <Foundation/Foundation.h>
#include <math.h>
#include <pthread.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

#if defined(__has_feature) && __has_feature(objc_arc)
#define OBJC_ARC_ENABLED 1
#define OBJC_POOL_BEGIN @autoreleasepool {
#define OBJC_POOL_END }
#else
#define OBJC_ARC_ENABLED 0
#define OBJC_POOL_BEGIN { NSAutoreleasePool *_objc_pool = [[NSAutoreleasePool alloc] init];
#define OBJC_POOL_END [_objc_pool drain]; }
#endif

typedef struct {
    size_t width;
    size_t height;
    uint8_t *pixels;
    uint8_t minByte;
    uint8_t maxByte;
    double mean;
    uint64_t sum;
    BOOL ok;
} ProcessedImage;

static size_t clampSize(long long v, long long lo, long long hi) {
    if (v < lo) return (size_t)lo;
    if (v > hi) return (size_t)hi;
    return (size_t)v;
}

static BOOL parseP6Header(
    const uint8_t *buf,
    size_t len,
    size_t *outW,
    size_t *outH,
    size_t *outOffset
) {
    size_t i = 0;
    char tokens[4][64];
    int tokCount = 0;

    while (tokCount < 4 && i < len) {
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
            memcpy(tokens[tokCount], buf + start, tlen);
            tokens[tokCount][tlen] = '\0';
            tokCount++;
        }
    }

    if (tokCount < 4 || strcmp(tokens[0], "P6") != 0 || strtol(tokens[3], NULL, 10) != 255) {
        return NO;
    }

    *outW = (size_t)strtoull(tokens[1], NULL, 10);
    *outH = (size_t)strtoull(tokens[2], NULL, 10);
    *outOffset = i + 1;
    return YES;
}

typedef struct {
    size_t yStart;
    size_t yEnd;
    double localMin;
    double localMax;
} RowRange;

typedef struct {
    size_t inW;
    size_t inH;
    size_t outW;
    size_t outH;
    const double *gray;
    double *resized;
    double *blurred;
    double *edges;
    RowRange *ranges;
} ImagePipelineCtx;

static void runResizeRange(const ImagePipelineCtx *ctx, size_t idx) {
    size_t inW = ctx->inW;
    size_t inH = ctx->inH;
    size_t outW = ctx->outW;
    size_t outH = ctx->outH;
    const double *gray = ctx->gray;
    double *resized = ctx->resized;
    size_t yStart = ctx->ranges[idx].yStart;
    size_t yEnd = ctx->ranges[idx].yEnd;
    for (size_t dy = yStart; dy < yEnd; dy++) {
        double sy = outH > 1 ? ((double)dy * (double)(inH - 1)) / (double)(outH - 1) : 0.0;
        size_t y0 = (size_t)floor(sy);
        size_t y1 = y0 + 1 < inH ? y0 + 1 : inH - 1;
        double fy = sy - (double)y0;
        double *rowOut = resized + dy * outW;
        for (size_t dx = 0; dx < outW; dx++) {
            double sx = outW > 1 ? ((double)dx * (double)(inW - 1)) / (double)(outW - 1) : 0.0;
            size_t x0 = (size_t)floor(sx);
            size_t x1 = x0 + 1 < inW ? x0 + 1 : inW - 1;
            double fx = sx - (double)x0;
            double v00 = gray[y0 * inW + x0];
            double v10 = gray[y0 * inW + x1];
            double v01 = gray[y1 * inW + x0];
            double v11 = gray[y1 * inW + x1];
            rowOut[dx] = (1.0 - fx) * (1.0 - fy) * v00
                + fx * (1.0 - fy) * v10
                + (1.0 - fx) * fy * v01
                + fx * fy * v11;
        }
    }
}

static void runBlurRange(const ImagePipelineCtx *ctx, size_t idx) {
    static const double weights[5] = {1.0, 4.0, 6.0, 4.0, 1.0};
    size_t outW = ctx->outW;
    size_t outH = ctx->outH;
    const double *resized = ctx->resized;
    double *blurred = ctx->blurred;
    long long maxX = (long long)outW - 1;
    long long maxY = (long long)outH - 1;
    size_t yStart = ctx->ranges[idx].yStart;
    size_t yEnd = ctx->ranges[idx].yEnd;
    for (size_t y = yStart; y < yEnd; y++) {
        double *rowOut = blurred + y * outW;
        for (size_t x = 0; x < outW; x++) {
            double acc = 0.0;
            for (long long ky = -2; ky <= 2; ky++) {
                size_t sy = clampSize((long long)y + ky, 0, maxY);
                double wy = weights[ky + 2];
                const double *srcRow = resized + sy * outW;
                for (long long kx = -2; kx <= 2; kx++) {
                    size_t sx = clampSize((long long)x + kx, 0, maxX);
                    acc += srcRow[sx] * wy * weights[kx + 2];
                }
            }
            rowOut[x] = acc / 256.0;
        }
    }
}

static void runSobelRange(const ImagePipelineCtx *ctx, size_t idx) {
    size_t outW = ctx->outW;
    size_t outH = ctx->outH;
    const double *blurred = ctx->blurred;
    double *edges = ctx->edges;
    long long maxX = (long long)outW - 1;
    long long maxY = (long long)outH - 1;
    size_t yStart = ctx->ranges[idx].yStart;
    size_t yEnd = ctx->ranges[idx].yEnd;
    double localMin = INFINITY;
    double localMax = -INFINITY;
    for (size_t y = yStart; y < yEnd; y++) {
        size_t ym1 = clampSize((long long)y - 1, 0, maxY) * outW;
        size_t y0 = y * outW;
        size_t yp1 = clampSize((long long)y + 1, 0, maxY) * outW;
        double *rowOut = edges + y0;
        for (size_t x = 0; x < outW; x++) {
            size_t xm1 = clampSize((long long)x - 1, 0, maxX);
            size_t xp1 = clampSize((long long)x + 1, 0, maxX);
            double gx = -blurred[ym1 + xm1] + blurred[ym1 + xp1]
                - 2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1]
                - blurred[yp1 + xm1] + blurred[yp1 + xp1];
            double gy = -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1]
                + blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1];
            double mag = hypot(gx, gy);
            rowOut[x] = mag;
            if (mag < localMin) localMin = mag;
            if (mag > localMax) localMax = mag;
        }
    }
    ctx->ranges[idx].localMin = localMin;
    ctx->ranges[idx].localMax = localMax;
}

#if !(defined(__APPLE__) && OBJC_ARC_ENABLED)
typedef void (*RangeStageFn)(const ImagePipelineCtx *, size_t);

typedef struct {
    const ImagePipelineCtx *ctx;
    size_t idx;
    RangeStageFn fn;
} StageTaskArg;

static void *stageWorkerMain(void *arg) {
    StageTaskArg *task = (StageTaskArg *)arg;
    task->fn(task->ctx, task->idx);
    return NULL;
}

static void runParallelStage(const ImagePipelineCtx *ctx, size_t activeTasks, RangeStageFn fn) {
    if (activeTasks <= 1) {
        fn(ctx, 0);
        return;
    }
    pthread_t *threads = (pthread_t *)calloc(activeTasks, sizeof(pthread_t));
    StageTaskArg *args = (StageTaskArg *)calloc(activeTasks, sizeof(StageTaskArg));
    size_t spawned = 0;
    for (size_t i = 1; i < activeTasks; i++) {
        args[i].ctx = ctx;
        args[i].idx = i;
        args[i].fn = fn;
        if (pthread_create(&threads[spawned], NULL, stageWorkerMain, &args[i]) == 0) {
            spawned++;
        } else {
            fn(ctx, i);
        }
    }
    fn(ctx, 0);
    for (size_t i = 0; i < spawned; i++) {
        pthread_join(threads[i], NULL);
    }
    free(args);
    free(threads);
}
#endif

static ProcessedImage processImage(const uint8_t *raw, size_t rawLen, size_t outW, size_t outH, size_t workers) {
    ProcessedImage result = {outW, outH, NULL, 0, 0, 0.0, 0, NO};

    size_t inW = 0, inH = 0, offset = 0;
    if (!parseP6Header(raw, rawLen, &inW, &inH, &offset)) {
        return result;
    }
    size_t inCount = inW * inH;
    if (rawLen < offset + inCount * 3) {
        return result;
    }

    double *gray = (double *)malloc(inCount * sizeof(double));
    size_t outCount = outW * outH;
    double *resized = (double *)malloc(outCount * sizeof(double));
    double *blurred = (double *)malloc(outCount * sizeof(double));
    double *edges = (double *)malloc(outCount * sizeof(double));
    uint8_t *pixels = (uint8_t *)malloc(outCount);
    if (!gray || !resized || !blurred || !edges || !pixels) {
        free(gray);
        free(resized);
        free(blurred);
        free(edges);
        free(pixels);
        return result;
    }

    for (size_t i = 0; i < inCount; i++) {
        size_t p = offset + i * 3;
        gray[i] = 0.299 * (double)raw[p] + 0.587 * (double)raw[p + 1] + 0.114 * (double)raw[p + 2];
    }

    size_t threadCount = workers < outH ? workers : outH;
    if (threadCount < 1) {
        threadCount = 1;
    }
    RowRange *ranges = (RowRange *)calloc(threadCount, sizeof(RowRange));
    if (!ranges) {
        free(gray);
        free(resized);
        free(blurred);
        free(edges);
        free(pixels);
        return result;
    }

    size_t rowsPerChunk = (outH + threadCount - 1) / threadCount;
    size_t activeTasks = 0;
    for (size_t i = 0; i < threadCount; i++) {
        size_t yStart = i * rowsPerChunk;
        if (yStart >= outH) {
            break;
        }
        size_t yEnd = yStart + rowsPerChunk;
        if (yEnd > outH) {
            yEnd = outH;
        }
        ranges[activeTasks].yStart = yStart;
        ranges[activeTasks].yEnd = yEnd;
        ranges[activeTasks].localMin = INFINITY;
        ranges[activeTasks].localMax = -INFINITY;
        activeTasks++;
    }

    ImagePipelineCtx ctx;
    ctx.inW = inW;
    ctx.inH = inH;
    ctx.outW = outW;
    ctx.outH = outH;
    ctx.gray = gray;
    ctx.resized = resized;
    ctx.blurred = blurred;
    ctx.edges = edges;
    ctx.ranges = ranges;

#if defined(__APPLE__) && OBJC_ARC_ENABLED
    if (activeTasks <= 1) {
        runResizeRange(&ctx, 0);
        runBlurRange(&ctx, 0);
        runSobelRange(&ctx, 0);
    } else {
        dispatch_queue_t queue = dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0);
        const ImagePipelineCtx *ctxPtr = &ctx;
        dispatch_apply(activeTasks, queue, ^(size_t idx) { runResizeRange(ctxPtr, idx); });
        dispatch_apply(activeTasks, queue, ^(size_t idx) { runBlurRange(ctxPtr, idx); });
        dispatch_apply(activeTasks, queue, ^(size_t idx) { runSobelRange(ctxPtr, idx); });
    }
#else
    runParallelStage(&ctx, activeTasks, runResizeRange);
    runParallelStage(&ctx, activeTasks, runBlurRange);
    runParallelStage(&ctx, activeTasks, runSobelRange);
#endif

    double minV = INFINITY;
    double maxV = -INFINITY;
    for (size_t i = 0; i < activeTasks; i++) {
        if (ranges[i].localMin < minV) minV = ranges[i].localMin;
        if (ranges[i].localMax > maxV) maxV = ranges[i].localMax;
    }

    double span = maxV - minV;
    uint8_t minByte = 255;
    uint8_t maxByte = 0;
    uint64_t sum = 0;

    for (size_t i = 0; i < outCount; i++) {
        uint8_t val = 0;
        if (span >= 1e-12) {
            double scaled = floor(((edges[i] - minV) * 255.0) / span + 0.5);
            if (scaled < 0.0) {
                val = 0;
            } else if (scaled > 255.0) {
                val = 255;
            } else {
                val = (uint8_t)scaled;
            }
        }
        pixels[i] = val;
        if (val < minByte) minByte = val;
        if (val > maxByte) maxByte = val;
        sum += (uint64_t)val;
    }

    free(ranges);
    free(gray);
    free(resized);
    free(blurred);
    free(edges);

    result.pixels = pixels;
    result.minByte = minByte;
    result.maxByte = maxByte;
    result.sum = sum;
    result.mean = (double)sum / (double)outCount;
    result.ok = YES;
    return result;
}
