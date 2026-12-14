#define _POSIX_C_SOURCE 200809L

#include <ctype.h>
#include <errno.h>
#include <inttypes.h>
#include <netdb.h>
#include <pthread.h>
#include <signal.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

typedef struct {
    char *id;
    int64_t timeout_ms;
} Job;

typedef enum {
    OUTCOME_OK,
    OUTCOME_HTTP_ERROR,
    OUTCOME_TIMEOUT
} OutcomeKind;

typedef struct {
    const char *id;
    OutcomeKind kind;
    int64_t detail;
} JobResult;

typedef struct {
    struct sockaddr_storage addr;
    socklen_t addrlen;
    int family;
    int socktype;
    int protocol;
    char host_header[256];
    const Job *jobs;
    size_t job_count;
    JobResult *results;
    pthread_mutex_t lock;
    size_t next_index;
} Shared;

static int64_t now_ms(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (int64_t)ts.tv_sec * 1000 + (int64_t)(ts.tv_nsec / 1000000);
}

static bool set_socket_timeout(int fd, int optname, int64_t ms) {
    if (ms < 1) {
        ms = 1;
    }
    struct timeval tv;
    tv.tv_sec = (time_t)(ms / 1000);
    tv.tv_usec = (suseconds_t)((ms % 1000) * 1000);
    return setsockopt(fd, SOL_SOCKET, optname, &tv, sizeof(tv)) == 0;
}

static void percent_encode(const char *src, char *dst, size_t dst_cap) {
    static const char hex[] = "0123456789ABCDEF";
    size_t out = 0;
    for (size_t i = 0; src[i] != '\0'; i++) {
        unsigned char c = (unsigned char)src[i];
        bool safe = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') ||
                    (c >= '0' && c <= '9') || c == '-' || c == '_' || c == '.' || c == '~';
        if (safe) {
            if (out + 1 >= dst_cap) {
                break;
            }
            dst[out++] = (char)c;
        } else {
            if (out + 3 >= dst_cap) {
                break;
            }
            dst[out++] = '%';
            dst[out++] = hex[c >> 4];
            dst[out++] = hex[c & 0x0F];
        }
    }
    dst[out] = '\0';
}

static bool header_contains_chunked(const char *headers, size_t hdr_len) {
    size_t i = 0;
    while (i < hdr_len) {
        size_t line_start = i;
        while (i < hdr_len && headers[i] != '\n') {
            i++;
        }
        size_t line_end = i;
        if (i < hdr_len && headers[i] == '\n') {
            i++;
        }
        if (line_end > line_start && headers[line_end - 1] == '\r') {
            line_end--;
        }
        const char *colon = NULL;
        for (size_t k = line_start; k < line_end; k++) {
            if (headers[k] == ':') {
                colon = headers + k;
                break;
            }
        }
        if (!colon) {
            continue;
        }
        size_t key_len = (size_t)(colon - (headers + line_start));
        const char *target_key = "transfer-encoding";
        if (key_len == strlen(target_key)) {
            bool match = true;
            for (size_t k = 0; k < key_len; k++) {
                if (tolower((unsigned char)headers[line_start + k]) != target_key[k]) {
                    match = false;
                    break;
                }
            }
            if (match) {
                const char *val = colon + 1;
                size_t val_len = (size_t)((headers + line_end) - val);
                const char *needle = "chunked";
                size_t nlen = strlen(needle);
                for (size_t k = 0; k + nlen <= val_len; k++) {
                    bool found = true;
                    for (size_t m = 0; m < nlen; m++) {
                        if (tolower((unsigned char)val[k + m]) != needle[m]) {
                            found = false;
                            break;
                        }
                    }
                    if (found) {
                        return true;
                    }
                }
            }
        }
    }
    return false;
}

static bool decode_chunked(const char *raw, size_t raw_len, char **out_buf, size_t *out_len) {
    size_t cap = raw_len + 1;
    char *decoded = (char *)malloc(cap);
    if (!decoded) {
        return false;
    }
    size_t dlen = 0;
    size_t pos = 0;

    while (pos < raw_len) {
        size_t crlf = pos;
        bool found = false;
        while (crlf + 1 < raw_len) {
            if (raw[crlf] == '\r' && raw[crlf + 1] == '\n') {
                found = true;
                break;
            }
            crlf++;
        }
        if (!found) {
            free(decoded);
            return false;
        }

        size_t hex_len = crlf - pos;
        char size_str[64];
        size_t copy_len = hex_len < sizeof(size_str) - 1 ? hex_len : sizeof(size_str) - 1;
        memcpy(size_str, raw + pos, copy_len);
        size_str[copy_len] = '\0';
        char *semi = strchr(size_str, ';');
        if (semi) {
            *semi = '\0';
        }
        char *endp = NULL;
        unsigned long long chunk_size = strtoull(size_str, &endp, 16);
        if (endp == size_str) {
            free(decoded);
            return false;
        }
        pos = crlf + 2;
        if (chunk_size == 0) {
            decoded[dlen] = '\0';
            *out_buf = decoded;
            *out_len = dlen;
            return true;
        }
        if (pos + (size_t)chunk_size > raw_len) {
            free(decoded);
            return false;
        }
        memcpy(decoded + dlen, raw + pos, (size_t)chunk_size);
        dlen += (size_t)chunk_size;
        pos += (size_t)chunk_size;
        if (pos + 2 <= raw_len && raw[pos] == '\r' && raw[pos + 1] == '\n') {
            pos += 2;
        }
    }

    decoded[dlen] = '\0';
    *out_buf = decoded;
    *out_len = dlen;
    return true;
}

static void execute_job(const Shared *shared, const Job *job, JobResult *out) {
    out->id = job->id;
    out->kind = OUTCOME_TIMEOUT;
    out->detail = 0;

    int64_t deadline = now_ms() + job->timeout_ms;
    int64_t rem = deadline - now_ms();
    if (rem <= 0) {
        return;
    }

    int fd = socket(shared->family, shared->socktype, shared->protocol);
    if (fd < 0) {
        return;
    }

    if (!set_socket_timeout(fd, SO_SNDTIMEO, rem) || !set_socket_timeout(fd, SO_RCVTIMEO, rem)) {
        close(fd);
        return;
    }

    if (connect(fd, (const struct sockaddr *)&shared->addr, shared->addrlen) != 0) {
        close(fd);
        return;
    }

    char encoded_id[512];
    percent_encode(job->id, encoded_id, sizeof(encoded_id));

    char request[1024];
    int req_len = snprintf(
        request,
        sizeof(request),
        "GET /job/%s HTTP/1.1\r\nHost: %s\r\nConnection: close\r\n\r\n",
        encoded_id,
        shared->host_header
    );
    if (req_len <= 0 || (size_t)req_len >= sizeof(request)) {
        close(fd);
        return;
    }

    size_t sent = 0;
    while (sent < (size_t)req_len) {
        rem = deadline - now_ms();
        if (rem <= 0 || !set_socket_timeout(fd, SO_SNDTIMEO, rem)) {
            close(fd);
            return;
        }
        ssize_t n = send(fd, request + sent, (size_t)req_len - sent, 0);
        if (n < 0) {
            if (errno == EINTR) {
                continue;
            }
            close(fd);
            return;
        }
        sent += (size_t)n;
    }

    size_t resp_cap = 1024;
    size_t resp_len = 0;
    char *resp = (char *)malloc(resp_cap);
    if (!resp) {
        close(fd);
        return;
    }

    char chunk[4096];
    for (;;) {
        rem = deadline - now_ms();
        if (rem <= 0 || !set_socket_timeout(fd, SO_RCVTIMEO, rem)) {
            free(resp);
            close(fd);
            return;
        }
        ssize_t n = recv(fd, chunk, sizeof(chunk), 0);
        if (n > 0) {
            if (resp_len + (size_t)n + 1 > resp_cap) {
                while (resp_len + (size_t)n + 1 > resp_cap) {
                    resp_cap *= 2;
                }
                char *next = (char *)realloc(resp, resp_cap);
                if (!next) {
                    free(resp);
                    close(fd);
                    return;
                }
                resp = next;
            }
            memcpy(resp + resp_len, chunk, (size_t)n);
            resp_len += (size_t)n;
        } else if (n == 0) {
            break;
        } else {
            if (errno == EINTR) {
                continue;
            }
            free(resp);
            close(fd);
            return;
        }
    }
    close(fd);
    resp[resp_len] = '\0';

    size_t hdr_end = 0;
    size_t body_start = 0;
    bool found_sep = false;
    for (size_t i = 0; i + 3 < resp_len; i++) {
        if (resp[i] == '\r' && resp[i + 1] == '\n' && resp[i + 2] == '\r' && resp[i + 3] == '\n') {
            hdr_end = i;
            body_start = i + 4;
            found_sep = true;
            break;
        }
    }
    if (!found_sep) {
        for (size_t i = 0; i + 1 < resp_len; i++) {
            if (resp[i] == '\n' && resp[i + 1] == '\n') {
                hdr_end = i;
                body_start = i + 2;
                found_sep = true;
                break;
            }
        }
    }
    if (!found_sep) {
        free(resp);
        return;
    }

    const char *sp1 = memchr(resp, ' ', hdr_end);
    if (!sp1) {
        free(resp);
        return;
    }
    while ((size_t)(sp1 - resp) < hdr_end && *sp1 == ' ') {
        sp1++;
    }
    char *status_end = NULL;
    long status_code = strtol(sp1, &status_end, 10);
    if (status_end == sp1 || status_code <= 0) {
        free(resp);
        return;
    }

    if (status_code != 200) {
        out->kind = OUTCOME_HTTP_ERROR;
        out->detail = (int64_t)status_code;
        free(resp);
        return;
    }

    const char *body_ptr = resp + body_start;
    size_t body_len = resp_len - body_start;
    char *decoded = NULL;

    if (header_contains_chunked(resp, hdr_end)) {
        size_t decoded_len = 0;
        if (!decode_chunked(body_ptr, body_len, &decoded, &decoded_len)) {
            free(resp);
            return;
        }
        body_ptr = decoded;
        body_len = decoded_len;
    }

    size_t start = 0;
    while (start < body_len && isspace((unsigned char)body_ptr[start])) {
        start++;
    }
    size_t end = body_len;
    while (end > start && isspace((unsigned char)body_ptr[end - 1])) {
        end--;
    }

    if (end > start) {
        char num_buf[64];
        size_t copy_len = (end - start) < sizeof(num_buf) - 1 ? (end - start) : sizeof(num_buf) - 1;
        memcpy(num_buf, body_ptr + start, copy_len);
        num_buf[copy_len] = '\0';
        char *endp = NULL;
        long long value = strtoll(num_buf, &endp, 10);
        if (endp == num_buf + copy_len) {
            out->kind = OUTCOME_OK;
            out->detail = (int64_t)value;
        }
    }

    free(decoded);
    free(resp);
}

static void *worker_main(void *arg) {
    Shared *shared = (Shared *)arg;
    for (;;) {
        pthread_mutex_lock(&shared->lock);
        size_t idx = shared->next_index;
        if (idx < shared->job_count) {
            shared->next_index++;
        }
        pthread_mutex_unlock(&shared->lock);

        if (idx >= shared->job_count) {
            break;
        }
        execute_job(shared, &shared->jobs[idx], &shared->results[idx]);
    }
    return NULL;
}

static int compare_results(const void *a, const void *b) {
    const JobResult *ra = (const JobResult *)a;
    const JobResult *rb = (const JobResult *)b;
    return strcmp(ra->id, rb->id);
}

static void parse_base_url(const char *base_url, char *host, size_t host_cap, char *port, size_t port_cap, char *host_header, size_t hh_cap) {
    const char *p = base_url;
    if (strncmp(p, "http://", 7) == 0) {
        p += 7;
    }
    const char *slash = strchr(p, '/');
    size_t authority_len = slash ? (size_t)(slash - p) : strlen(p);
    const char *colon = memchr(p, ':', authority_len);

    if (colon) {
        size_t hlen = (size_t)(colon - p);
        size_t plen = authority_len - hlen - 1;
        if (hlen >= host_cap) hlen = host_cap - 1;
        if (plen >= port_cap) plen = port_cap - 1;
        memcpy(host, p, hlen);
        host[hlen] = '\0';
        memcpy(port, colon + 1, plen);
        port[plen] = '\0';
        snprintf(host_header, hh_cap, "%s:%s", host, port);
    } else {
        size_t hlen = authority_len;
        if (hlen >= host_cap) hlen = host_cap - 1;
        memcpy(host, p, hlen);
        host[hlen] = '\0';
        snprintf(port, port_cap, "80");
        snprintf(host_header, hh_cap, "%s:80", host);
    }
}

int main(int argc, char **argv) {
    if (argc < 3) {
        fprintf(stderr, "Usage: program <base_url> <jobs_file> <concurrency>\n");
        return 1;
    }

    signal(SIGPIPE, SIG_IGN);

    const char *base_url = argv[1];
    const char *jobs_path = argv[2];
    size_t concurrency = 4;
    if (argc > 3) {
        long parsed = strtol(argv[3], NULL, 10);
        concurrency = parsed > 1 ? (size_t)parsed : 1;
    }

    char host[192];
    char port[32];
    Shared shared;
    memset(&shared, 0, sizeof(shared));
    parse_base_url(base_url, host, sizeof(host), port, sizeof(port), shared.host_header, sizeof(shared.host_header));

    struct addrinfo hints;
    memset(&hints, 0, sizeof(hints));
    hints.ai_family = AF_UNSPEC;
    hints.ai_socktype = SOCK_STREAM;

    struct addrinfo *res = NULL;
    if (getaddrinfo(host, port, &hints, &res) != 0 || !res) {
        fprintf(stderr, "Failed to resolve %s:%s\n", host, port);
        return 1;
    }
    memcpy(&shared.addr, res->ai_addr, res->ai_addrlen);
    shared.addrlen = res->ai_addrlen;
    shared.family = res->ai_family;
    shared.socktype = res->ai_socktype;
    shared.protocol = res->ai_protocol;
    freeaddrinfo(res);

    FILE *fp = fopen(jobs_path, "r");
    if (!fp) {
        fprintf(stderr, "Failed to open %s\n", jobs_path);
        return 1;
    }

    Job *jobs = NULL;
    size_t job_count = 0;
    size_t job_cap = 0;
    char line[1024];

    while (fgets(line, sizeof(line), fp)) {
        char *s = line;
        while (*s && isspace((unsigned char)*s)) {
            s++;
        }
        if (*s == '\0' || *s == '#') {
            continue;
        }
        char id_buf[256];
        long long timeout_ms = 0;
        if (sscanf(s, "%255s %lld", id_buf, &timeout_ms) == 2) {
            if (job_count == job_cap) {
                job_cap = job_cap ? job_cap * 2 : 32;
                Job *next = (Job *)realloc(jobs, job_cap * sizeof(Job));
                if (!next) {
                    fclose(fp);
                    return 1;
                }
                jobs = next;
            }
            size_t id_len = strlen(id_buf);
            jobs[job_count].id = (char *)malloc(id_len + 1);
            if (!jobs[job_count].id) {
                fclose(fp);
                return 1;
            }
            memcpy(jobs[job_count].id, id_buf, id_len + 1);
            jobs[job_count].timeout_ms = (int64_t)timeout_ms;
            job_count++;
        }
    }
    fclose(fp);

    JobResult *results = NULL;
    if (job_count > 0) {
        results = (JobResult *)calloc(job_count, sizeof(JobResult));
        if (!results) {
            return 1;
        }

        shared.jobs = jobs;
        shared.job_count = job_count;
        shared.results = results;
        shared.next_index = 0;
        pthread_mutex_init(&shared.lock, NULL);

        size_t worker_count = concurrency < job_count ? concurrency : job_count;
        pthread_t *threads = (pthread_t *)malloc(worker_count * sizeof(pthread_t));
        if (!threads) {
            return 1;
        }
        for (size_t i = 0; i < worker_count; i++) {
            pthread_create(&threads[i], NULL, worker_main, &shared);
        }
        for (size_t i = 0; i < worker_count; i++) {
            pthread_join(threads[i], NULL);
        }

        free(threads);
        pthread_mutex_destroy(&shared.lock);

        qsort(results, job_count, sizeof(JobResult), compare_results);
    }

    size_t completed = 0;
    size_t failed = 0;
    int64_t checksum = 0;

    for (size_t i = 0; i < job_count; i++) {
        if (results[i].kind == OUTCOME_OK) {
            completed++;
            checksum += results[i].detail;
            printf("%s ok %" PRId64 "\n", results[i].id, results[i].detail);
        } else if (results[i].kind == OUTCOME_HTTP_ERROR) {
            failed++;
            printf("%s http_error %" PRId64 "\n", results[i].id, results[i].detail);
        } else {
            failed++;
            printf("%s timeout\n", results[i].id);
        }
    }
    printf("completed %zu failed %zu checksum %" PRId64 "\n", completed, failed, checksum);

    free(results);
    for (size_t i = 0; i < job_count; i++) {
        free(jobs[i].id);
    }
    free(jobs);
    return 0;
}
