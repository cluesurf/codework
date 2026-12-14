#import <Foundation/Foundation.h>
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <netdb.h>
#include <poll.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

typedef NS_ENUM(NSInteger, JobOutcomeKind) {
    JobOutcomeOk,
    JobOutcomeHttpError,
    JobOutcomeTimeout
};

@interface JobSpec : NSObject
@property (nonatomic, copy) NSString *jobId;
@property (nonatomic, assign) int64_t timeoutMs;
@end

@implementation JobSpec
@end

@interface JobResult : NSObject
@property (nonatomic, copy) NSString *jobId;
@property (nonatomic, assign) JobOutcomeKind kind;
@property (nonatomic, assign) int64_t detail;
@end

@implementation JobResult
@end

typedef struct {
    struct sockaddr_storage addr;
    socklen_t addrlen;
    int family;
    int socktype;
    int protocol;
    char hostHeader[256];
    char basePath[256];
} ResolvedEndpoint;

static int64_t nowMs(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (int64_t)ts.tv_sec * 1000 + (int64_t)(ts.tv_nsec / 1000000);
}

static BOOL waitSocket(int fd, short events, int64_t deadlineMs) {
    for (;;) {
        int64_t rem = deadlineMs - nowMs();
        if (rem <= 0) {
            return NO;
        }
        int waitMs = rem > INT32_MAX ? INT32_MAX : (int)rem;
        struct pollfd pfd;
        pfd.fd = fd;
        pfd.events = events;
        pfd.revents = 0;
        int rc = poll(&pfd, 1, waitMs);
        if (rc > 0) {
            return YES;
        }
        if (rc == 0) {
            return NO;
        }
        if (errno == EINTR) {
            continue;
        }
        return NO;
    }
}

static NSData *decodeChunkedBody(const uint8_t *raw, NSUInteger rawLen) {
    NSMutableData *out = [NSMutableData dataWithCapacity:rawLen];
    NSUInteger pos = 0;

    while (pos < rawLen) {
        NSUInteger crlf = pos;
        BOOL found = NO;
        while (crlf + 1 < rawLen) {
            if (raw[crlf] == '\r' && raw[crlf + 1] == '\n') {
                found = YES;
                break;
            }
            crlf++;
        }
        if (!found) {
            return nil;
        }

        char sizeStr[64];
        NSUInteger hexLen = crlf - pos;
        NSUInteger copyLen = hexLen < sizeof(sizeStr) - 1 ? hexLen : sizeof(sizeStr) - 1;
        memcpy(sizeStr, raw + pos, copyLen);
        sizeStr[copyLen] = '\0';
        char *semi = strchr(sizeStr, ';');
        if (semi) {
            *semi = '\0';
        }
        char *endp = NULL;
        unsigned long long chunkSize = strtoull(sizeStr, &endp, 16);
        if (endp == sizeStr) {
            return nil;
        }
        pos = crlf + 2;
        if (chunkSize == 0) {
            return out;
        }
        if (pos + (NSUInteger)chunkSize > rawLen) {
            return nil;
        }
        [out appendBytes:raw + pos length:(NSUInteger)chunkSize];
        pos += (NSUInteger)chunkSize;
        if (pos + 2 <= rawLen && raw[pos] == '\r' && raw[pos + 1] == '\n') {
            pos += 2;
        }
    }
    return out;
}

static JobResult *executeJob(JobSpec *job, const ResolvedEndpoint *endpoint) {
    JobResult *result = [[JobResult alloc] init];
    result.jobId = job.jobId;
    result.kind = JobOutcomeTimeout;
    result.detail = 0;

    int64_t deadlineMs = nowMs() + (job.timeoutMs > 1 ? job.timeoutMs : 1);
    int fd = socket(endpoint->family, endpoint->socktype, endpoint->protocol);
    if (fd < 0) {
        return result;
    }

#ifdef SO_NOSIGPIPE
    int noSigPipe = 1;
    setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &noSigPipe, sizeof(noSigPipe));
#endif

    int flags = fcntl(fd, F_GETFL, 0);
    if (flags >= 0) {
        fcntl(fd, F_SETFL, flags | O_NONBLOCK);
    }

    int rc = connect(fd, (const struct sockaddr *)&endpoint->addr, endpoint->addrlen);
    if (rc < 0) {
        if (errno != EINPROGRESS) {
            close(fd);
            return result;
        }
        if (!waitSocket(fd, POLLOUT, deadlineMs)) {
            close(fd);
            return result;
        }
        int soError = 0;
        socklen_t errLen = sizeof(soError);
        if (getsockopt(fd, SOL_SOCKET, SO_ERROR, &soError, &errLen) != 0 || soError != 0) {
            close(fd);
            return result;
        }
    }

    NSCharacterSet *allowed = [NSCharacterSet URLPathAllowedCharacterSet];
    NSString *encodedId = [job.jobId stringByAddingPercentEncodingWithAllowedCharacters:allowed] ?: job.jobId;
    NSString *requestStr = [NSString stringWithFormat:@"GET %s/job/%@ HTTP/1.1\r\nHost: %s\r\nConnection: close\r\n\r\n",
                            endpoint->basePath,
                            encodedId,
                            endpoint->hostHeader];
    NSData *reqData = [requestStr dataUsingEncoding:NSUTF8StringEncoding];
    const uint8_t *reqBytes = (const uint8_t *)reqData.bytes;
    NSUInteger reqLen = reqData.length;
    NSUInteger sent = 0;

    while (sent < reqLen) {
        if (!waitSocket(fd, POLLOUT, deadlineMs)) {
            close(fd);
            return result;
        }
        ssize_t n = send(fd, reqBytes + sent, reqLen - sent, 0);
        if (n > 0) {
            sent += (NSUInteger)n;
        } else if (n < 0 && (errno == EAGAIN || errno == EWOULDBLOCK || errno == EINTR)) {
            continue;
        } else {
            close(fd);
            return result;
        }
    }

    NSMutableData *responseData = [NSMutableData dataWithCapacity:1024];
    uint8_t buf[4096];
    for (;;) {
        if (!waitSocket(fd, POLLIN, deadlineMs)) {
            close(fd);
            return result;
        }
        ssize_t n = recv(fd, buf, sizeof(buf), 0);
        if (n > 0) {
            [responseData appendBytes:buf length:(NSUInteger)n];
        } else if (n == 0) {
            break;
        } else if (errno == EAGAIN || errno == EWOULDBLOCK || errno == EINTR) {
            continue;
        } else {
            close(fd);
            return result;
        }
    }
    close(fd);

    const uint8_t *respBytes = (const uint8_t *)responseData.bytes;
    NSUInteger respLen = responseData.length;
    NSInteger hdrEnd = -1;
    NSUInteger bodyStart = 0;

    for (NSUInteger i = 0; i + 3 < respLen; i++) {
        if (respBytes[i] == '\r' && respBytes[i + 1] == '\n' &&
            respBytes[i + 2] == '\r' && respBytes[i + 3] == '\n') {
            hdrEnd = (NSInteger)i;
            bodyStart = i + 4;
            break;
        }
    }
    if (hdrEnd < 0) {
        for (NSUInteger i = 0; i + 1 < respLen; i++) {
            if (respBytes[i] == '\n' && respBytes[i + 1] == '\n') {
                hdrEnd = (NSInteger)i;
                bodyStart = i + 2;
                break;
            }
        }
    }
    if (hdrEnd < 0) {
        return result;
    }

    NSString *headerText = [[NSString alloc] initWithBytes:respBytes
                                                    length:(NSUInteger)hdrEnd
                                                  encoding:NSUTF8StringEncoding];
    if (!headerText) {
        return result;
    }

    NSArray<NSString *> *headerLines = [headerText componentsSeparatedByString:@"\n"];
    if (headerLines.count == 0) {
        return result;
    }
    NSString *statusLine = [headerLines[0] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSArray<NSString *> *statusParts = [statusLine componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    NSInteger statusCode = 0;
    for (NSUInteger i = 1; i < statusParts.count; i++) {
        if (statusParts[i].length > 0) {
            statusCode = statusParts[i].integerValue;
            break;
        }
    }
    if (statusCode <= 0) {
        return result;
    }

    if (statusCode != 200) {
        result.kind = JobOutcomeHttpError;
        result.detail = (int64_t)statusCode;
        return result;
    }

    BOOL isChunked = NO;
    for (NSUInteger i = 1; i < headerLines.count; i++) {
        NSString *lower = headerLines[i].lowercaseString;
        if ([lower containsString:@"transfer-encoding:"] && [lower containsString:@"chunked"]) {
            isChunked = YES;
            break;
        }
    }

    NSData *bodyData = nil;
    if (isChunked) {
        bodyData = decodeChunkedBody(respBytes + bodyStart, respLen - bodyStart);
    } else {
        bodyData = [NSData dataWithBytes:respBytes + bodyStart length:respLen - bodyStart];
    }
    if (!bodyData) {
        return result;
    }

    NSString *bodyStr = [[NSString alloc] initWithData:bodyData encoding:NSUTF8StringEncoding];
    NSString *trimmed = [bodyStr stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) {
        return result;
    }
    const char *numStr = trimmed.UTF8String;
    char *endp = NULL;
    long long val = strtoll(numStr, &endp, 10);
    if (endp == numStr + strlen(numStr)) {
        result.kind = JobOutcomeOk;
        result.detail = (int64_t)val;
    }
    return result;
}

static BOOL resolveEndpoint(NSString *baseUrlStr, ResolvedEndpoint *out) {
    NSURL *url = [NSURL URLWithString:baseUrlStr];
    if (!url || !url.host) {
        return NO;
    }
    NSString *host = url.host;
    int portNum = url.port ? url.port.intValue : 80;
    NSString *portStr = [NSString stringWithFormat:@"%d", portNum];

    NSString *basePath = url.path ?: @"";
    if ([basePath isEqualToString:@"/"]) {
        basePath = @"";
    }
    while ([basePath hasSuffix:@"/"]) {
        basePath = [basePath substringToIndex:basePath.length - 1];
    }

    struct addrinfo hints;
    memset(&hints, 0, sizeof(hints));
    hints.ai_family = AF_UNSPEC;
    hints.ai_socktype = SOCK_STREAM;

    struct addrinfo *res = NULL;
    if (getaddrinfo(host.UTF8String, portStr.UTF8String, &hints, &res) != 0 || !res) {
        return NO;
    }

    memset(out, 0, sizeof(*out));
    memcpy(&out->addr, res->ai_addr, res->ai_addrlen);
    out->addrlen = res->ai_addrlen;
    out->family = res->ai_family;
    out->socktype = res->ai_socktype;
    out->protocol = res->ai_protocol;
    snprintf(out->hostHeader, sizeof(out->hostHeader), "%s:%d", host.UTF8String, portNum);
    snprintf(out->basePath, sizeof(out->basePath), "%s", basePath.UTF8String);
    freeaddrinfo(res);
    return YES;
}

int main(int argc, const char *argv[]) {
    @autoreleasepool {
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

        NSMutableArray<JobSpec *> *jobs = [NSMutableArray array];
        NSCharacterSet *ws = [NSCharacterSet whitespaceAndNewlineCharacterSet];
        NSArray<NSString *> *lines = [jobsContent componentsSeparatedByCharactersInSet:[NSCharacterSet newlineCharacterSet]];
        for (NSString *rawLine in lines) {
            NSString *line = [rawLine stringByTrimmingCharactersInSet:ws];
            if (line.length == 0 || [line hasPrefix:@"#"]) {
                continue;
            }
            NSArray<NSString *> *parts = [line componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
            NSMutableArray<NSString *> *filtered = [NSMutableArray array];
            for (NSString *p in parts) {
                if (p.length > 0) {
                    [filtered addObject:p];
                }
            }
            if (filtered.count >= 2) {
                JobSpec *spec = [[JobSpec alloc] init];
                spec.jobId = filtered[0];
                spec.timeoutMs = strtoll(filtered[1].UTF8String, NULL, 10);
                [jobs addObject:spec];
            }
        }

        NSMutableArray<JobResult *> *results = [NSMutableArray arrayWithCapacity:jobs.count];
        for (NSUInteger i = 0; i < jobs.count; i++) {
            [results addObject:(id)[NSNull null]];
        }

        if (jobs.count > 0) {
            NSUInteger workerCount = concurrency < jobs.count ? concurrency : jobs.count;
            __block NSUInteger nextIndex = 0;
            NSLock *lock = [[NSLock alloc] init];
            dispatch_group_t group = dispatch_group_create();
            dispatch_queue_t queue = dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0);

            for (NSUInteger w = 0; w < workerCount; w++) {
                dispatch_group_async(group, queue, ^{
                    @autoreleasepool {
                        for (;;) {
                            [lock lock];
                            NSUInteger idx = nextIndex;
                            if (idx < jobs.count) {
                                nextIndex++;
                            }
                            [lock unlock];

                            if (idx >= jobs.count) {
                                break;
                            }
                            JobResult *res = executeJob(jobs[idx], &endpoint);
                            [lock lock];
                            results[idx] = res;
                            [lock unlock];
                        }
                    }
                });
            }

            dispatch_group_wait(group, DISPATCH_TIME_FOREVER);

            [results sortUsingComparator:^NSComparisonResult(JobResult *a, JobResult *b) {
                return [a.jobId compare:b.jobId options:NSLiteralSearch];
            }];
        }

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
    }
    return 0;
}
