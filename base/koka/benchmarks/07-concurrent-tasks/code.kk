import std/num/int32

extern import
  c header-end "
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <errno.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>
#include <pthread.h>
#include <poll.h>
#include <sys/types.h>
#include <sys/socket.h>
#include <netdb.h>

typedef struct {
  char* id;
  int timeout_ms;
  int kind; /* 0 = ok, 1 = http_error, 2 = timeout */
  long long val;
  int status;
} cw_job_t;

typedef struct {
  char host[256];
  char port[32];
  char base_path[512];
  cw_job_t* jobs;
  int count;
  int next_idx;
  pthread_mutex_t mu;
} cw_pool_t;

static long long cw_now_ms(void) {
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);
  return (long long)ts.tv_sec * 1000LL + (long long)(ts.tv_nsec / 1000000LL);
}

static int cw_hex(char* dst, unsigned char b) {
  static const char* hex = \"0123456789ABCDEF\";
  dst[0] = '%';
  dst[1] = hex[(b >> 4) & 0xF];
  dst[2] = hex[b & 0xF];
  return 3;
}

static void cw_pct_encode(const char* src, char* dst, size_t cap) {
  size_t j = 0;
  for (size_t i = 0; src[i] && j + 4 < cap; i++) {
    unsigned char c = (unsigned char)src[i];
    if ((c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') ||
        (c >= '0' && c <= '9') || c == '-' || c == '_' || c == '.' || c == '~') {
      dst[j++] = (char)c;
    } else {
      j += (size_t)cw_hex(dst + j, c);
    }
  }
  dst[j] = '\\0';
}

static int cw_parse_base_url(const char* url, char* host, char* port, char* base_path) {
  const char* p = url;
  if (strncmp(p, \"http://\", 7) == 0) p += 7;
  const char* slash = strchr(p, '/');
  size_t hp_len = slash ? (size_t)(slash - p) : strlen(p);
  if (hp_len == 0 || hp_len >= 256) return -1;
  char hp[256];
  memcpy(hp, p, hp_len);
  hp[hp_len] = '\\0';
  char* colon = strrchr(hp, ':');
  if (colon) {
    *colon = '\\0';
    snprintf(host, 256, \"%s\", hp);
    snprintf(port, 32, \"%s\", colon + 1);
  } else {
    snprintf(host, 256, \"%s\", hp);
    snprintf(port, 32, \"%s\", \"80\");
  }
  if (slash) {
    snprintf(base_path, 512, \"%s\", slash);
    size_t bl = strlen(base_path);
    while (bl > 0 && base_path[bl - 1] == '/') base_path[--bl] = '\\0';
  } else {
    base_path[0] = '\\0';
  }
  return 0;
}

static int cw_ascii_lower(int c) {
  return (c >= 'A' && c <= 'Z') ? (c + 32) : c;
}

static int cw_contains_ci(const char* hay, size_t hay_len, const char* needle) {
  size_t nlen = strlen(needle);
  if (nlen == 0 || hay_len < nlen) return 0;
  for (size_t i = 0; i + nlen <= hay_len; i++) {
    size_t j = 0;
    while (j < nlen && cw_ascii_lower((unsigned char)hay[i + j]) == cw_ascii_lower((unsigned char)needle[j])) j++;
    if (j == nlen) return 1;
  }
  return 0;
}

static int cw_is_chunked(const char* hdr, size_t hdr_len) {
  size_t pos = 0;
  while (pos < hdr_len) {
    size_t end = pos;
    while (end < hdr_len && hdr[end] != '\\n') end++;
    size_t line_len = end - pos;
    if (line_len > 0 && hdr[pos + line_len - 1] == '\\r') line_len--;
    if (line_len >= 18) {
      const char* key = \"transfer-encoding:\";
      size_t k = 0;
      while (k < 18 && cw_ascii_lower((unsigned char)hdr[pos + k]) == key[k]) k++;
      if (k == 18 && cw_contains_ci(hdr + pos + 18, line_len - 18, \"chunked\")) {
        return 1;
      }
    }
    pos = (end < hdr_len) ? (end + 1) : hdr_len;
  }
  return 0;
}

static int cw_decode_chunked(const char* raw, size_t raw_len, char* out, size_t* out_len) {
  size_t pos = 0;
  size_t w = 0;
  while (pos < raw_len) {
    size_t line_end = pos;
    while (line_end + 1 < raw_len && !(raw[line_end] == '\\r' && raw[line_end + 1] == '\\n')) {
      line_end++;
    }
    if (line_end + 1 >= raw_len) return -1;
    size_t p = pos;
    while (p < line_end && (raw[p] == ' ' || raw[p] == '\\t')) p++;
    size_t chunk_sz = 0;
    int has_digit = 0;
    while (p < line_end) {
      char c = raw[p];
      int d = -1;
      if (c >= '0' && c <= '9') d = c - '0';
      else if (c >= 'a' && c <= 'f') d = c - 'a' + 10;
      else if (c >= 'A' && c <= 'F') d = c - 'A' + 10;
      else break;
      has_digit = 1;
      chunk_sz = chunk_sz * 16 + (size_t)d;
      p++;
    }
    if (!has_digit) return -1;
    pos = line_end + 2;
    if (chunk_sz == 0) {
      out[w] = '\\0';
      *out_len = w;
      return 0;
    }
    if (pos + chunk_sz > raw_len) return -1;
    memcpy(out + w, raw + pos, chunk_sz);
    w += chunk_sz;
    pos += chunk_sz;
    if (pos + 1 < raw_len && raw[pos] == '\\r' && raw[pos + 1] == '\\n') {
      pos += 2;
    }
  }
  out[w] = '\\0';
  *out_len = w;
  return 0;
}

static void cw_run_one(const cw_pool_t* pool, cw_job_t* job) {
  job->kind = 2;
  long long deadline = cw_now_ms() + (long long)job->timeout_ms;
  struct addrinfo hints;
  memset(&hints, 0, sizeof(hints));
  hints.ai_family = AF_UNSPEC;
  hints.ai_socktype = SOCK_STREAM;
  struct addrinfo* res = NULL;
  if (getaddrinfo(pool->host, pool->port, &hints, &res) != 0 || !res) return;

  int fd = -1;
  for (struct addrinfo* ai = res; ai; ai = ai->ai_next) {
    fd = socket(ai->ai_family, ai->ai_socktype, ai->ai_protocol);
    if (fd < 0) continue;
    int flags = fcntl(fd, F_GETFL, 0);
    fcntl(fd, F_SETFL, flags | O_NONBLOCK);
    int rc = connect(fd, ai->ai_addr, ai->ai_addrlen);
    if (rc == 0) break;
    if (errno == EINPROGRESS) {
      long long rem = deadline - cw_now_ms();
      if (rem <= 0) { close(fd); fd = -1; continue; }
      struct pollfd pfd = { fd, POLLOUT, 0 };
      int pr = poll(&pfd, 1, (int)rem);
      int err = 0;
      socklen_t elen = sizeof(err);
      if (pr > 0 && getsockopt(fd, SOL_SOCKET, SO_ERROR, &err, &elen) == 0 && err == 0) break;
    }
    close(fd);
    fd = -1;
  }
  freeaddrinfo(res);
  if (fd < 0) return;

  char enc_id[1024];
  cw_pct_encode(job->id, enc_id, sizeof(enc_id));
  char req[2048];
  int req_len = snprintf(req, sizeof(req),
    \"GET %s/job/%s HTTP/1.1\\r\\nHost: %s:%s\\r\\nConnection: close\\r\\n\\r\\n\",
    pool->base_path, enc_id, pool->host, pool->port);

  int sent = 0;
  while (sent < req_len) {
    long long rem = deadline - cw_now_ms();
    if (rem <= 0) { close(fd); return; }
    struct pollfd pfd = { fd, POLLOUT, 0 };
    if (poll(&pfd, 1, (int)rem) <= 0) { close(fd); return; }
    ssize_t n = send(fd, req + sent, (size_t)(req_len - sent), 0);
    if (n <= 0) {
      if (n < 0 && (errno == EAGAIN || errno == EWOULDBLOCK)) continue;
      close(fd);
      return;
    }
    sent += (int)n;
  }

  size_t cap = 4096;
  size_t len = 0;
  char* buf = (char*)malloc(cap);
  if (!buf) { close(fd); return; }

  for (;;) {
    long long rem = deadline - cw_now_ms();
    if (rem <= 0) { free(buf); close(fd); return; }
    struct pollfd pfd = { fd, POLLIN, 0 };
    int pr = poll(&pfd, 1, (int)rem);
    if (pr <= 0) { free(buf); close(fd); return; }
    if (len + 1024 >= cap) {
      cap *= 2;
      char* nb = (char*)realloc(buf, cap);
      if (!nb) { free(buf); close(fd); return; }
      buf = nb;
    }
    ssize_t n = recv(fd, buf + len, cap - len - 1, 0);
    if (n == 0) break;
    if (n < 0) {
      if (errno == EAGAIN || errno == EWOULDBLOCK) continue;
      free(buf);
      close(fd);
      return;
    }
    len += (size_t)n;
  }
  close(fd);
  buf[len] = '\\0';

  char* hdr_end = strstr(buf, \"\\r\\n\\r\\n\");
  int sep_len = 4;
  if (!hdr_end) { hdr_end = strstr(buf, \"\\n\\n\"); sep_len = 2; }
  if (!hdr_end) { free(buf); return; }

  int status = 0;
  char* sp = strchr(buf, ' ');
  if (sp && sp < hdr_end) status = atoi(sp + 1);
  if (status <= 0) { free(buf); return; }

  if (status != 200) {
    job->kind = 1;
    job->status = status;
    free(buf);
    return;
  }

  size_t hdr_len = (size_t)(hdr_end - buf);
  char* body_raw = hdr_end + sep_len;
  size_t body_raw_len = len - (size_t)(body_raw - buf);
  char* decoded = NULL;
  char* body = body_raw;
  if (cw_is_chunked(buf, hdr_len)) {
    decoded = (char*)malloc(body_raw_len + 1);
    size_t dlen = 0;
    if (!decoded || cw_decode_chunked(body_raw, body_raw_len, decoded, &dlen) != 0) {
      free(decoded);
      free(buf);
      return;
    }
    body = decoded;
  }

  while (*body == ' ' || *body == '\\t' || *body == '\\r' || *body == '\\n') body++;
  size_t blen = strlen(body);
  while (blen > 0 && (body[blen - 1] == ' ' || body[blen - 1] == '\\t' || body[blen - 1] == '\\r' || body[blen - 1] == '\\n')) {
    body[--blen] = '\\0';
  }
  if (blen == 0) { free(decoded); free(buf); return; }
  char* endp = NULL;
  long long v = strtoll(body, &endp, 10);
  if (endp == body || *endp != '\\0') { free(decoded); free(buf); return; }
  job->kind = 0;
  job->val = v;
  free(decoded);
  free(buf);
}

static void* cw_worker(void* arg) {
  cw_pool_t* pool = (cw_pool_t*)arg;
  for (;;) {
    pthread_mutex_lock(&pool->mu);
    int idx = pool->next_idx++;
    pthread_mutex_unlock(&pool->mu);
    if (idx >= pool->count) break;
    cw_run_one(pool, &pool->jobs[idx]);
  }
  return NULL;
}

static kk_string_t kk_run_http_pool(kk_string_t base_url_s, kk_string_t jobs_s, int32_t conc, kk_context_t* ctx) {
  kk_ssize_t blen = 0;
  kk_ssize_t jlen = 0;
  const char* base_url = kk_string_cbuf_borrow(base_url_s, &blen, ctx);
  const char* jobs_txt = kk_string_cbuf_borrow(jobs_s, &jlen, ctx);

  cw_pool_t pool;
  memset(&pool, 0, sizeof(pool));
  if (cw_parse_base_url(base_url, pool.host, pool.port, pool.base_path) != 0) {
    kk_string_drop(base_url_s, ctx);
    kk_string_drop(jobs_s, ctx);
    return kk_string_alloc_from_qutf8(\"\", ctx);
  }

  int cap = 64;
  pool.jobs = (cw_job_t*)malloc((size_t)cap * sizeof(cw_job_t));
  char* copy = (char*)malloc((size_t)jlen + 1);
  memcpy(copy, jobs_txt, (size_t)jlen);
  copy[jlen] = '\\0';

  char* p = copy;
  while (*p) {
    char* nl = strchr(p, '\\n');
    if (nl) *nl = '\\0';
    char* line = p;
    while (*line == ' ' || *line == '\\t' || *line == '\\r') line++;
    if (*line && *line != '#') {
      char* sp = line;
      while (*sp && *sp != ' ' && *sp != '\\t' && *sp != '\\r') sp++;
      if (*sp) {
        *sp++ = '\\0';
        while (*sp == ' ' || *sp == '\\t' || *sp == '\\r') sp++;
        int tms = atoi(sp);
        if (tms >= 0) {
          if (pool.count >= cap) {
            cap *= 2;
            pool.jobs = (cw_job_t*)realloc(pool.jobs, (size_t)cap * sizeof(cw_job_t));
          }
          cw_job_t* j = &pool.jobs[pool.count++];
          j->id = strdup(line);
          j->timeout_ms = tms;
          j->kind = 2;
          j->val = 0;
          j->status = 0;
        }
      }
    }
    if (!nl) break;
    p = nl + 1;
  }
  free(copy);
  kk_string_drop(base_url_s, ctx);
  kk_string_drop(jobs_s, ctx);

  int nthreads = conc < 1 ? 1 : (int)conc;
  if (nthreads > pool.count) nthreads = pool.count;
  if (nthreads > 0) {
    pthread_mutex_init(&pool.mu, NULL);
    pthread_t* ths = (pthread_t*)malloc((size_t)nthreads * sizeof(pthread_t));
    for (int i = 0; i < nthreads; i++) pthread_create(&ths[i], NULL, cw_worker, &pool);
    for (int i = 0; i < nthreads; i++) pthread_join(ths[i], NULL);
    free(ths);
    pthread_mutex_destroy(&pool.mu);
  }

  size_t out_cap = (size_t)(pool.count + 1) * 128;
  size_t out_len = 0;
  char* out = (char*)malloc(out_cap);
  out[0] = '\\0';
  for (int i = 0; i < pool.count; i++) {
    cw_job_t* j = &pool.jobs[i];
    char line[512];
    int n = 0;
    if (j->kind == 0) n = snprintf(line, sizeof(line), \"%s ok %lld\\n\", j->id, j->val);
    else if (j->kind == 1) n = snprintf(line, sizeof(line), \"%s http_error %d\\n\", j->id, j->status);
    else n = snprintf(line, sizeof(line), \"%s timeout\\n\", j->id);
    if (out_len + (size_t)n + 1 >= out_cap) {
      out_cap *= 2;
      out = (char*)realloc(out, out_cap);
    }
    memcpy(out + out_len, line, (size_t)n);
    out_len += (size_t)n;
    out[out_len] = '\\0';
    free(j->id);
  }
  free(pool.jobs);
  kk_string_t res = kk_string_alloc_from_qutf8(out, ctx);
  free(out);
  return res;
}
  "

extern c-run-http-pool(base-url : string, jobs-text : string, concurrency : int32) : io string
  c "kk_run_http_pool"

pub type job-outcome
  JOk(value : int)
  JHttpError(status : int)
  JTimeout

pub struct job-result
  id : string
  outcome : job-outcome

fun merge-results(xs : list<job-result>, ys : list<job-result>) : div list<job-result>
  match (xs, ys)
    (Nil, _) -> ys
    (_, Nil) -> xs
    (Cons(x, xr), Cons(y, yr)) ->
      if x.id <= y.id then Cons(x, merge-results(xr, ys))
      else Cons(y, merge-results(xs, yr))

fun split-results(xs : list<job-result>, a : list<job-result>, b : list<job-result>) : (list<job-result>, list<job-result>)
  match xs
    Nil -> (a, b)
    Cons(x, Nil) -> (Cons(x, a), b)
    Cons(x, Cons(y, rest)) -> split-results(rest, Cons(x, a), Cons(y, b))

fun sort-results(xs : list<job-result>) : div list<job-result>
  match xs
    Nil -> Nil
    Cons(_, Nil) -> xs
    _ ->
      val (l, r) = split-results(xs, Nil, Nil)
      merge-results(sort-results(l), sort-results(r))

fun parse-result-line(line : string) : maybe<job-result>
  val parts = line.trim.split(" ")
  match parts
    Cons(jid, Cons("ok", Cons(vstr, _))) ->
      match parse-int(vstr)
        Just(v) -> Just(Job-result(jid, JOk(v)))
        Nothing -> Just(Job-result(jid, JTimeout))
    Cons(jid, Cons("http_error", Cons(cstr, _))) ->
      match parse-int(cstr)
        Just(c) -> Just(Job-result(jid, JHttpError(c)))
        Nothing -> Just(Job-result(jid, JTimeout))
    Cons(jid, Cons("timeout", _)) -> Just(Job-result(jid, JTimeout))
    _ -> Nothing

pub fun run-jobs(base-url : string, jobs-text : string, conc : int) : <io,div> list<job-result>
  val raw-out = c-run-http-pool(base-url, jobs-text, conc.int32)
  var results : list<job-result> := Nil
  raw-out.split("\n").foreach fn(line)
    val t = line.trim
    if !t.is-empty then
      match parse-result-line(t)
        Just(r) -> results := Cons(r, results)
        Nothing -> ()
  sort-results(results)
