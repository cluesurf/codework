#import <Foundation/Foundation.h>
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <netdb.h>
#include <poll.h>
#include <pthread.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

#if defined(__has_feature) && __has_feature(objc_arc)
#define OBJC_ARC_ENABLED 1
#define OBJC_AUTORELEASE(x) (x)
#define OBJC_RELEASE(x) ((void)0)
#define OBJC_POOL_BEGIN @autoreleasepool {
#define OBJC_POOL_END }
#else
#define OBJC_ARC_ENABLED 0
#define OBJC_AUTORELEASE(x) [(x) autorelease]
#define OBJC_RELEASE(x) [(x) release]
#define OBJC_POOL_BEGIN { NSAutoreleasePool *_objc_pool = [[NSAutoreleasePool alloc] init];
#define OBJC_POOL_END [_objc_pool drain]; }
#endif

typedef enum {
    JobOutcomeOk,
    JobOutcomeHttpError,
    JobOutcomeTimeout
} JobOutcomeKind;

@interface JobSpec : NSObject {
    NSString *_jobId;
    int64_t _timeoutMs;
}
@property (nonatomic, copy) NSString *jobId;
@property (nonatomic, assign) int64_t timeoutMs;
@end

@implementation JobSpec
@synthesize jobId = _jobId;
@synthesize timeoutMs = _timeoutMs;

#if !OBJC_ARC_ENABLED
- (void)dealloc {
    [_jobId release];
    [super dealloc];
}
#endif
@end

@interface JobResult : NSObject {
    NSString *_jobId;
    JobOutcomeKind _kind;
    int64_t _detail;
}
@property (nonatomic, copy) NSString *jobId;
@property (nonatomic, assign) JobOutcomeKind kind;
@property (nonatomic, assign) int64_t detail;
@end

@implementation JobResult
@synthesize jobId = _jobId;
@synthesize kind = _kind;
@synthesize detail = _detail;

#if !OBJC_ARC_ENABLED
- (void)dealloc {
    [_jobId release];
    [super dealloc];
}
#endif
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

static NSString *percentEncodeSegment(NSString *input) {
    const char *utf8 = input.UTF8String;
    if (!utf8) {
        return @"";
    }
    size_t len = strlen(utf8);
    char *buf = (char *)malloc(len * 3 + 1);
    if (!buf) {
        return input;
    }
    static const char hex[] = "0123456789ABCDEF";
    size_t out = 0;
    for (size_t i = 0; i < len; i++) {
        unsigned char c = (unsigned char)utf8[i];
        if ((c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') ||
            (c >= '0' && c <= '9') || c == '-' || c == '.' || c == '_' || c == '~') {
            buf[out++] = (char)c;
        } else {
            buf[out++] = '%';
            buf[out++] = hex[(c >> 4) & 0xF];
            buf[out++] = hex[c & 0xF];
        }
    }
    buf[out] = '\0';
    NSString *encoded = [NSString stringWithUTF8String:buf];
    free(buf);
    return encoded ? encoded : input;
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
    JobResult *result = OBJC_AUTORELEASE([[JobResult alloc] init]);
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

    NSString *encodedId = percentEncodeSegment(job.jobId);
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

    NSString *headerText = OBJC_AUTORELEASE([[NSString alloc] initWithBytes:respBytes
                                                                     length:(NSUInteger)hdrEnd
                                                                   encoding:NSUTF8StringEncoding]);
    if (!headerText) {
        return result;
    }

    NSArray *headerLines = [headerText componentsSeparatedByString:@"\n"];
    if (headerLines.count == 0) {
        return result;
    }
    NSString *statusLine = [[headerLines objectAtIndex:0] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSArray *statusParts = [statusLine componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    NSInteger statusCode = 0;
    for (NSUInteger i = 1; i < statusParts.count; i++) {
        NSString *part = [statusParts objectAtIndex:i];
        if (part.length > 0) {
            statusCode = part.integerValue;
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
        NSString *lower = [[headerLines objectAtIndex:i] lowercaseString];
        if ([lower rangeOfString:@"transfer-encoding:"].location != NSNotFound &&
            [lower rangeOfString:@"chunked"].location != NSNotFound) {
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

    NSString *bodyStr = OBJC_AUTORELEASE([[NSString alloc] initWithData:bodyData encoding:NSUTF8StringEncoding]);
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

    NSString *basePath = url.path ? url.path : @"";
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

static NSInteger compareJobResults(id lhs, id rhs, void *context) {
    (void)context;
    JobResult *a = (JobResult *)lhs;
    JobResult *b = (JobResult *)rhs;
    return [a.jobId compare:b.jobId options:NSLiteralSearch];
}

#if !(defined(__APPLE__) && OBJC_ARC_ENABLED)
typedef struct {
    NSArray *jobs;
    NSMutableArray *results;
    const ResolvedEndpoint *endpoint;
    NSLock *lock;
    NSUInteger nextIndex;
} JobWorkerContext;

static void *jobWorkerMain(void *arg) {
    JobWorkerContext *ctx = (JobWorkerContext *)arg;
    OBJC_POOL_BEGIN
        for (;;) {
            [ctx->lock lock];
            NSUInteger idx = ctx->nextIndex;
            if (idx < ctx->jobs.count) {
                ctx->nextIndex++;
            }
            [ctx->lock unlock];

            if (idx >= ctx->jobs.count) {
                break;
            }
            OBJC_POOL_BEGIN
                JobSpec *spec = [ctx->jobs objectAtIndex:idx];
                JobResult *res = executeJob(spec, ctx->endpoint);
                [ctx->lock lock];
                [ctx->results replaceObjectAtIndex:idx withObject:res];
                [ctx->lock unlock];
            OBJC_POOL_END
        }
    OBJC_POOL_END
    return NULL;
}
#endif

static NSArray *runJobs(NSArray *jobs, const ResolvedEndpoint *endpoint, NSUInteger concurrency) {
    NSMutableArray *results = [NSMutableArray arrayWithCapacity:jobs.count];
    for (NSUInteger i = 0; i < jobs.count; i++) {
        [results addObject:(id)[NSNull null]];
    }

    if (jobs.count > 0) {
        NSUInteger workerCount = concurrency < jobs.count ? concurrency : jobs.count;
        NSLock *lock = [[NSLock alloc] init];
#if defined(__APPLE__) && OBJC_ARC_ENABLED
        __block NSUInteger nextIndex = 0;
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
                        JobResult *res = executeJob([jobs objectAtIndex:idx], endpoint);
                        [lock lock];
                        [results replaceObjectAtIndex:idx withObject:res];
                        [lock unlock];
                    }
                }
            });
        }

        dispatch_group_wait(group, DISPATCH_TIME_FOREVER);
#else
        JobWorkerContext ctx;
        ctx.jobs = jobs;
        ctx.results = results;
        ctx.endpoint = endpoint;
        ctx.lock = lock;
        ctx.nextIndex = 0;

        pthread_t *threads = (pthread_t *)calloc(workerCount, sizeof(pthread_t));
        NSUInteger spawned = 0;
        for (NSUInteger w = 0; w < workerCount; w++) {
            if (pthread_create(&threads[spawned], NULL, jobWorkerMain, &ctx) == 0) {
                spawned++;
            }
        }
        if (spawned == 0) {
            jobWorkerMain(&ctx);
        }
        for (NSUInteger w = 0; w < spawned; w++) {
            pthread_join(threads[w], NULL);
        }
        free(threads);
#endif
        OBJC_RELEASE(lock);

        [results sortUsingFunction:compareJobResults context:NULL];
    }

    return results;
}
