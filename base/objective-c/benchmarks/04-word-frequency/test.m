#import "code.m"

int main(int argc, const char *argv[]) {
    OBJC_POOL_BEGIN
        if (argc < 2) {
            fprintf(stderr, "Usage: program <input_file> [top_n]\n");
            return 1;
        }

        NSString *filePath = [NSString stringWithUTF8String:argv[1]];
        size_t topN = 10;
        if (argc > 2) {
            long parsed = strtol(argv[2], NULL, 10);
            topN = parsed > 0 ? (size_t)parsed : 0;
        }

        NSError *error = nil;
        NSData *data = [NSData dataWithContentsOfFile:filePath options:0 error:&error];
        if (!data) {
            fprintf(stderr, "Failed to open %s: %s\n",
                    argv[1],
                    error ? error.localizedDescription.UTF8String : "unknown error");
            return 1;
        }

        FrequencyResult *result = countWordsInData(data);
        if (!result) {
            return 1;
        }

        size_t printCount = topN < result.entries.count ? topN : result.entries.count;
        for (size_t i = 0; i < printCount; i++) {
            WordEntry *entry = [result.entries objectAtIndex:i];
            printf("%s %llu\n", entry.word.UTF8String, (unsigned long long)entry.count);
        }
        printf("total %llu unique %zu\n", (unsigned long long)result.total, result.unique);
    OBJC_POOL_END
    return 0;
}
