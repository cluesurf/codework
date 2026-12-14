#import "code.m"
#include <inttypes.h>
#include <stdio.h>

int main(int argc, const char *argv[]) {
    OBJC_POOL_BEGIN
        if (argc < 5) {
            fprintf(stderr, "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n");
            return 1;
        }

        NSString *inputPath = [NSString stringWithUTF8String:argv[1]];
        const char *outputPath = argv[2];
        size_t outW = (size_t)strtoull(argv[3], NULL, 10);
        size_t outH = (size_t)strtoull(argv[4], NULL, 10);
        size_t workers = 1;
        if (argc > 5) {
            long w = strtol(argv[5], NULL, 10);
            workers = w > 1 ? (size_t)w : 1;
        }
        if (outW == 0 || outH == 0) {
            fprintf(stderr, "Invalid output dimensions\n");
            return 1;
        }

        NSError *readErr = nil;
        NSData *rawData = [NSData dataWithContentsOfFile:inputPath options:0 error:&readErr];
        if (!rawData) {
            fprintf(stderr, "Failed to open %s\n", argv[1]);
            return 1;
        }

        ProcessedImage image = processImage((const uint8_t *)rawData.bytes, (size_t)rawData.length, outW, outH, workers);
        if (!image.ok) {
            fprintf(stderr, "Invalid P6 PPM input\n");
            return 1;
        }

        FILE *outFp = fopen(outputPath, "wb");
        if (!outFp) {
            fprintf(stderr, "Failed to open %s for writing\n", outputPath);
            free(image.pixels);
            return 1;
        }
        fprintf(outFp, "P5\n%zu %zu\n255\n", image.width, image.height);
        fwrite(image.pixels, 1, image.width * image.height, outFp);
        fclose(outFp);

        printf("dimensions %zux%zu min %u max %u mean %.4f sum %" PRIu64 "\n",
               image.width,
               image.height,
               (unsigned)image.minByte,
               (unsigned)image.maxByte,
               image.mean,
               image.sum);

        free(image.pixels);
    OBJC_POOL_END
    return 0;
}
