import std/os/env
import std/num/float64
import std/num/int32
import code

extern import
  c header-end "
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
  FILE* f = fopen(p, \"rb\");
  kk_string_drop(path_s, ctx);
  if (!f) return kk_string_alloc_from_qutf8(\"\", ctx);
  fseek(f, 0, SEEK_END);
  long sz = ftell(f);
  fseek(f, 0, SEEK_SET);
  if (sz <= 0) {
    fclose(f);
    return kk_string_alloc_from_qutf8(\"\", ctx);
  }
  unsigned char* raw = (unsigned char*)malloc((size_t)sz);
  size_t got = fread(raw, 1, (size_t)sz, f);
  fclose(f);
  static const char* hex = \"0123456789abcdef\";
  char* out = (char*)malloc(got * 2 + 1);
  for (size_t i = 0; i < got; i++) {
    out[i * 2] = hex[(raw[i] >> 4) & 0xF];
    out[i * 2 + 1] = hex[raw[i] & 0xF];
  }
  out[got * 2] = '\\0';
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
  FILE* f = fopen(p, \"wb\");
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
  "

extern c-read-bin-hex(path : string) : io string
  c "kk_read_bin_hex"

extern c-write-bin-hex(path : string, hex : string) : io int32
  c "kk_write_bin_hex"

fun hex-digit-val(c : char) : int
  if c >= '0' && c <= '9' then c.int - 48
  else if c >= 'a' && c <= 'f' then c.int - 87
  else if c >= 'A' && c <= 'F' then c.int - 55
  else 0

fun hex-to-bytes-vec(hex : string) : exn vector<int>
  val cs = hex.list.vector
  val n = cs.length / 2
  vector-init(n) fn(i)
    hex-digit-val(cs[i * 2]) * 16 + hex-digit-val(cs[i * 2 + 1])

fun is-ws-byte(b : int) : bool
  b == 32 || b == 9 || b == 10 || b == 13

fun parse-p6-header(raw : vector<int>) : <exn,div> (int, int, int)
  val total = raw.length
  var idx := 0
  var tokens : list<string> := Nil
  var tok-count := 0

  while { tok-count < 4 && idx < total }
    while { idx < total && is-ws-byte(raw[idx]) }
      idx := idx + 1
    if idx < total && raw[idx] == 35 then
      while { idx < total && raw[idx] != 10 }
        idx := idx + 1
    else
      var chars : list<char> := Nil
      while { idx < total && !is-ws-byte(raw[idx]) && raw[idx] != 35 }
        chars := Cons(char(raw[idx]), chars)
        idx := idx + 1
      match chars
        Nil -> ()
        _ ->
          tokens := Cons(chars.reverse.string, tokens)
          tok-count := tok-count + 1

  val ordered = tokens.reverse
  match ordered
    Cons("P6", Cons(ws, Cons(hs, Cons(ms, _)))) ->
      val w = parse-int(ws).default(0)
      val h = parse-int(hs).default(0)
      val maxv = parse-int(ms).default(0)
      if w <= 0 || h <= 0 || maxv != 255 then throw("Invalid P6 header")
      (w, h, idx + 1)
    _ -> throw("Invalid P6 PPM magic")

fun pow10-int(d : int) : int
  var acc := 1
  for(1, d) fn(_)
    acc := acc * 10
  acc

fun pad-left-zero(s : string, width : int) : string
  val len = s.count
  if len >= width then s
  else
    var prefix := ""
    for(1, width - len) fn(_)
      prefix := prefix ++ "0"
    prefix ++ s

fun format-fixed(x : float64, decimals : int) : string
  val scale-int = pow10-int(decimals)
  val scale = scale-int.float64
  val neg = x < 0.0
  val abs-x = if neg then 0.0 - x else x
  val scaled = floor(abs-x * scale + 0.5).int
  val int-part = scaled / scale-int
  val frac-part = scaled % scale-int
  val sign = if neg && scaled != 0 then "-" else ""
  sign ++ int-part.show ++ "." ++ pad-left-zero(frac-part.show, decimals)

pub fun main()
  val args = get-args()
  val (in-path, out-path, out-w, out-h) = match args
    Cons(ip, Cons(op, Cons(ws, Cons(hs, _)))) ->
      val w = parse-int(ws).default(0)
      val h = parse-int(hs).default(0)
      if w <= 0 || h <= 0 then throw("Invalid output dimensions")
      (ip, op, w, h)
    _ -> throw("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]")

  val hex-in = c-read-bin-hex(in-path)
  val raw = hex-to-bytes-vec(hex-in)
  val (in-w, in-h, data-offset) = parse-p6-header(raw)
  val in-count = in-w * in-h
  if raw.length < data-offset + in-count * 3 then throw("Truncated P6 pixel payload")

  val (pgm-hex, min-byte, max-byte, total-sum) = process-image(raw, in-w, in-h, data-offset, out-w, out-h)

  val ok = c-write-bin-hex(out-path, pgm-hex)
  if ok == 0.int32 then throw("Failed to write output PGM")

  val mean = total-sum.float64 / (out-w * out-h).float64
  println("dimensions " ++ out-w.show ++ "x" ++ out-h.show ++ " min " ++ min-byte.show ++ " max " ++ max-byte.show ++ " mean " ++ format-fixed(mean, 4) ++ " sum " ++ total-sum.show)
