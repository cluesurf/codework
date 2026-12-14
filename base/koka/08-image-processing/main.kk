import std/os/env
import std/num/float64
import std/num/int32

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

fun hex-to-bytes-vec(hex : string) : vector<int>
  val cs = hex.list.vector
  val n = cs.length / 2
  vector-init(n) fn(i)
    hex-digit-val(cs[i * 2]) * 16 + hex-digit-val(cs[i * 2 + 1])

fun byte-to-hex(b : int) : string
  val digits = vector(['0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'])
  val hi = (b / 16) % 16
  val lo = b % 16
  string([digits[hi], digits[lo]])

fun string-to-hex(s : string) : string
  var acc : list<string> := Nil
  s.list.foreach fn(c)
    acc := Cons(byte-to-hex(c.int), acc)
  acc.reverse.join

fun clamp-int(v : int, lo : int, hi : int) : int
  if v < lo then lo
  else if v > hi then hi
  else v

fun is-ws-byte(b : int) : bool
  b == 32 || b == 9 || b == 10 || b == 13

fun parse-p6-header(raw : vector<int>) : exn (int, int, int)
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

  val gray = vector-init(in-count) fn(i)
    val p = data-offset + i * 3
    val r = raw[p].float64
    val g = raw[p + 1].float64
    val b = raw[p + 2].float64
    0.299 * r + 0.587 * g + 0.114 * b

  val out-count = out-w * out-h
  val in-wf = (in-w - 1).float64
  val in-hf = (in-h - 1).float64
  val out-wf = (out-w - 1).float64
  val out-hf = (out-h - 1).float64

  val resized = vector-init(out-count) fn(idx)
    val dy = idx / out-w
    val dx = idx % out-w
    val sy = if out-h > 1 then dy.float64 * in-hf / out-hf else 0.0
    val sx = if out-w > 1 then dx.float64 * in-wf / out-wf else 0.0
    val y0 = floor(sy).int
    val x0 = floor(sx).int
    val y1 = if y0 + 1 < in-h then y0 + 1 else in-h - 1
    val x1 = if x0 + 1 < in-w then x0 + 1 else in-w - 1
    val fy = sy - y0.float64
    val fx = sx - x0.float64
    val v00 = gray[y0 * in-w + x0]
    val v10 = gray[y0 * in-w + x1]
    val v01 = gray[y1 * in-w + x0]
    val v11 = gray[y1 * in-w + x1]
    (1.0 - fx) * (1.0 - fy) * v00 +
    fx * (1.0 - fy) * v10 +
    (1.0 - fx) * fy * v01 +
    fx * fy * v11

  val weights = vector([1.0, 4.0, 6.0, 4.0, 1.0])
  val max-x = out-w - 1
  val max-y = out-h - 1

  val blurred = vector-init(out-count) fn(idx)
    val y = idx / out-w
    val x = idx % out-w
    var acc := 0.0
    for(0, 4) fn(ky)
      val sy = clamp-int(y + ky - 2, 0, max-y)
      val wy = weights[ky]
      val row-off = sy * out-w
      for(0, 4) fn(kx)
        val sx = clamp-int(x + kx - 2, 0, max-x)
        acc := acc + resized[row-off + sx] * wy * weights[kx]
    acc / 256.0

  var edges := vector(out-count, 0.0)
  var min-v := 1.0e308
  var max-v := -1.0e308

  for(0, out-h - 1) fn(y)
    val ym1 = clamp-int(y - 1, 0, max-y) * out-w
    val y0 = y * out-w
    val yp1 = clamp-int(y + 1, 0, max-y) * out-w
    for(0, out-w - 1) fn(x)
      val xm1 = clamp-int(x - 1, 0, max-x)
      val xp1 = clamp-int(x + 1, 0, max-x)
      val gx = 0.0 - blurred[ym1 + xm1] + blurred[ym1 + xp1] -
               2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
               blurred[yp1 + xm1] + blurred[yp1 + xp1]
      val gy = 0.0 - blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1] +
               blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1]
      val mag = sqrt(gx * gx + gy * gy)
      edges[y0 + x] := mag
      if mag < min-v then min-v := mag
      if mag > max-v then max-v := mag

  val span = max-v - min-v
  var min-byte := 255
  var max-byte := 0
  var total-sum := 0
  var hex-chunks : list<string> := Cons(string-to-hex("P5\n" ++ out-w.show ++ " " ++ out-h.show ++ "\n255\n"), Nil)

  for(0, out-count - 1) fn(i)
    val val-u8 =
      if span < 1.0e-12 then 0
      else
        val scaled = floor((edges[i] - min-v) * 255.0 / span + 0.5).int
        clamp-int(scaled, 0, 255)
    if val-u8 < min-byte then min-byte := val-u8
    if val-u8 > max-byte then max-byte := val-u8
    total-sum := total-sum + val-u8
    hex-chunks := Cons(byte-to-hex(val-u8), hex-chunks)

  val ok = c-write-bin-hex(out-path, hex-chunks.reverse.join)
  if ok == 0.int32 then throw("Failed to write output PGM")

  val mean = total-sum.float64 / out-count.float64
  println("dimensions " ++ out-w.show ++ "x" ++ out-h.show ++ " min " ++ min-byte.show ++ " max " ++ max-byte.show ++ " mean " ++ format-fixed(mean, 4) ++ " sum " ++ total-sum.show)
