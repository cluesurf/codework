#import "code.m"
#include <stdio.h>

int main(int argc, const char *argv[]) {
    OBJC_POOL_BEGIN
        if (argc < 2) {
            fprintf(stderr, "Usage: program <input_file>\n");
            return 1;
        }

        NSString *path = [NSString stringWithUTF8String:argv[1]];
        NSError *readErr = nil;
        NSString *content = [NSString stringWithContentsOfFile:path
                                                    encoding:NSUTF8StringEncoding
                                                       error:&readErr];
        if (!content) {
            fprintf(stderr, "Failed to open %s\n", argv[1]);
            return 1;
        }

        NSCharacterSet *ws = [NSCharacterSet whitespaceAndNewlineCharacterSet];
        NSArray *lines = [content componentsSeparatedByCharactersInSet:[NSCharacterSet newlineCharacterSet]];
        NSMutableArray *env = [NSMutableArray array];

        for (NSString *rawLine in lines) {
            OBJC_POOL_BEGIN
                NSString *line = [rawLine stringByTrimmingCharactersInSet:ws];
                if (line.length > 0 && ![line hasPrefix:@"#"]) {
                    EvalError err = EvalErrorNone;
                    double val = evaluateLine(line, env, &err);
                    if (err == EvalErrorNone) {
                        double normalized = fabs(val) < 1e-12 ? 0.0 : val;
                        printf("ok %.6f\n", normalized);
                    } else {
                        printf("error %s\n", errorTag(err));
                    }
                }
            OBJC_POOL_END
        }
    OBJC_POOL_END
    return 0;
}
