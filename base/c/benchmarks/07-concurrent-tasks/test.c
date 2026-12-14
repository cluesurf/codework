#include "code.c"
#include <inttypes.h>
#include <signal.h>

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
    if (run_jobs(&shared, jobs, job_count, concurrency, &results) != 0) {
        for (size_t i = 0; i < job_count; i++) {
            free(jobs[i].id);
        }
        free(jobs);
        return 1;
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
