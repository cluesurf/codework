import std/num/float64

fun byte-to-hex(b : int) : exn string
  val digits = vector(['0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'])
  val hi = (b / 16) % 16
  val lo = b % 16
  string([digits[hi], digits[lo]])

fun string-to-hex(s : string) : exn string
  var acc : list<string> := Nil
  s.list.foreach fn(c)
    acc := Cons(byte-to-hex(c.int), acc)
  acc.reverse.join

fun clamp-int(v : int, lo : int, hi : int) : int
  if v < lo then lo
  else if v > hi then hi
  else v

pub fun process-image(input-bytes : vector<int>, in-w : int, in-h : int, data-offset : int, out-w : int, out-h : int) : exn (string, int, int, int)
  val in-count = in-w * in-h
  val gray = vector-init(in-count) fn(i)
    val p = data-offset + i * 3
    val r = input-bytes[p].float64
    val g = input-bytes[p + 1].float64
    val b = input-bytes[p + 2].float64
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

  (hex-chunks.reverse.join, min-byte, max-byte, total-sum)
