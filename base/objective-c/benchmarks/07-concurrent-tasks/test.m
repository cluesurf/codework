#import "code.m"

int main(int argc, const char *argv[]) {
    OBJC_POOL_BEGIN
        if (argc < 4) {
            fprintf(stderr, "Usage: program <base_url> <jobs_file> <concurrency>\n");
            return 1;
        }

        signal(SIGPIPE, SIG_IGN);

        NSString *baseUrl = [NSString stringWithUTF8String:argv[1]];
        NSString *jobsPath = [NSString stringWithUTF8String:argv[2]];
        long parsedConc = strtol(argv[3], NULL, 10);
        NSUInteger concurrency = parsedConc > 1 ? (NSUInteger)parsedConc : 1;

        ResolvedEndpoint endpoint;
        if (!resolveEndpoint(baseUrl, &endpoint)) {
            fprintf(stderr, "Invalid base_url: %s\n", argv[1]);
            return 1;
        }

        NSError *readErr = nil;
        NSString *jobsContent = [NSString stringWithContentsOfFile:jobsPath
                                                        encoding:NSUTF8StringEncoding
                                                           error:&readErr];
        if (!jobsContent) {
            fprintf(stderr, "Failed to open %s\n", argv[2]);
            return 1;
        }

        NSMutableArray *jobs = [NSMutableArray array];
        NSCharacterSet *ws = [NSCharacterSet whitespaceAndNewlineCharacterSet];
        NSArray *lines = [jobsContent componentsSeparatedByCharactersInSet:[NSCharacterSet newlineCharacterSet]];
        for (NSString *rawLine in lines) {
            NSString *line = [rawLine stringByTrimmingCharactersInSet:ws];
            if (line.length == 0 || [line hasPrefix:@"#"]) {
                continue;
            }
            NSArray *parts = [line componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
            NSMutableArray *filtered = [NSMutableArray array];
            for (NSString *p in parts) {
                if (p.length > 0) {
                    [filtered addObject:p];
                }
            }
            if (filtered.count >= 2) {
                JobSpec *spec = [[JobSpec alloc] init];
                spec.jobId = [filtered objectAtIndex:0];
                spec.timeoutMs = strtoll([[filtered objectAtIndex:1] UTF8String], NULL, 10);
                [jobs addObject:spec];
                OBJC_RELEASE(spec);
            }
        }

        NSArray *results = runJobs(jobs, &endpoint, concurrency);

        size_t completed = 0;
        size_t failed = 0;
        int64_t checksum = 0;

        for (JobResult *res in results) {
            if (res.kind == JobOutcomeOk) {
                completed++;
                checksum += res.detail;
                printf("%s ok %" PRId64 "\n", res.jobId.UTF8String, res.detail);
            } else if (res.kind == JobOutcomeHttpError) {
                failed++;
                printf("%s http_error %" PRId64 "\n", res.jobId.UTF8String, res.detail);
            } else {
                failed++;
                printf("%s timeout\n", res.jobId.UTF8String);
            }
        }
        printf("completed %zu failed %zu checksum %" PRId64 "\n", completed, failed, checksum);
    OBJC_POOL_END
    return 0;
}
