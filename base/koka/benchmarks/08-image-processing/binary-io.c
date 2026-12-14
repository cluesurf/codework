#include <stdio.h>
#include <stdlib.h>

static int kk_hex_val(char c) {
  if (c >= '0' && c <= '9') return c - '0';
  if (c >= 'a' && c <= 'f') return c - 'a' + 10;
  if (c >= 'A' && c <= 'F') return c - 'A' + 10;
  return 0;
}

static kk_string_t kk_read_bin_hex(kk_string_t path_s, kk_context_t* ctx) {
  kk_ssize_t plen = 0;
  const char* p = kk_string_cbuf_borrow(path_s, &plen, ctx);
  FILE* f = fopen(p, "rb");
  kk_string_drop(path_s, ctx);
  if (!f) return kk_string_alloc_from_qutf8("", ctx);
  fseek(f, 0, SEEK_END);
  long sz = ftell(f);
  fseek(f, 0, SEEK_SET);
  if (sz <= 0) {
    fclose(f);
    return kk_string_alloc_from_qutf8("", ctx);
  }
  unsigned char* raw = (unsigned char*)malloc((size_t)sz);
  size_t got = fread(raw, 1, (size_t)sz, f);
  fclose(f);
  static const char* hex = "0123456789abcdef";
  char* out = (char*)malloc(got * 2 + 1);
  for (size_t i = 0; i < got; i++) {
    out[i * 2] = hex[(raw[i] >> 4) & 0xF];
    out[i * 2 + 1] = hex[raw[i] & 0xF];
  }
  out[got * 2] = '\0';
  free(raw);
  kk_string_t res = kk_string_alloc_from_qutf8(out, ctx);
  free(out);
  return res;
}

static int32_t kk_write_bin_hex(kk_string_t path_s, kk_string_t hex_s, kk_context_t* ctx) {
  kk_ssize_t plen = 0;
  kk_ssize_t hlen = 0;
  const char* p = kk_string_cbuf_borrow(path_s, &plen, ctx);
  const char* h = kk_string_cbuf_borrow(hex_s, &hlen, ctx);
  FILE* f = fopen(p, "wb");
  if (!f) {
    kk_string_drop(path_s, ctx);
    kk_string_drop(hex_s, ctx);
    return 0;
  }
  size_t nbytes = (size_t)(hlen / 2);
  unsigned char* raw = (unsigned char*)malloc(nbytes > 0 ? nbytes : 1);
  for (size_t i = 0; i < nbytes; i++) {
    raw[i] = (unsigned char)((kk_hex_val(h[i * 2]) << 4) | kk_hex_val(h[i * 2 + 1]));
  }
  fwrite(raw, 1, nbytes, f);
  fclose(f);
  free(raw);
  kk_string_drop(path_s, ctx);
  kk_string_drop(hex_s, ctx);
  return 1;
}
