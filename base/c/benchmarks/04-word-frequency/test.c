#include "code.c"
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

static uint8_t *read_all_bytes(const char *path, size_t *out_len) {
    FILE *fp = fopen(path, "rb");
    if (!fp) {
        fprintf(stderr, "Failed to open %s\n", path);
        exit(1);
    }
    size_t cap = 65536;
    size_t len = 0;
    uint8_t *buf = (uint8_t *)malloc(cap);
    if (!buf) {
        fclose(fp);
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
    for (;;) {
        if (len == cap) {
            cap *= 2;
            uint8_t *next = (uint8_t *)realloc(buf, cap);
            if (!next) {
                free(buf);
                fclose(fp);
                fprintf(stderr, "Allocation failed\n");
                exit(1);
            }
            buf = next;
        }
        size_t n = fread(buf + len, 1, cap - len, fp);
        len += n;
        if (n == 0) {
            break;
        }
    }
    fclose(fp);
    *out_len = len;
    return buf;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: program <input_file> [top_n]\n");
        return 1;
    }
    const char *file_path = argv[1];
    size_t top_n = 10;
    if (argc > 2) {
        long parsed = strtol(argv[2], NULL, 10);
        top_n = parsed > 0 ? (size_t)parsed : 0;
    }

    size_t file_len = 0;
    uint8_t *data = read_all_bytes(file_path, &file_len);

    FrequencyReport report;
    if (count_words(data, file_len, &report) != 0) {
        free(data);
        return 1;
    }

    size_t print_count = top_n < report.map.size ? top_n : report.map.size;
    for (size_t i = 0; i < print_count; i++) {
        printf("%s %" PRIu64 "\n", report.entries[i].word, report.entries[i].count);
    }
    printf("total %" PRIu64 " unique %zu\n", report.total, report.map.size);

    frequency_report_free(&report);
    free(data);
    return 0;
}
