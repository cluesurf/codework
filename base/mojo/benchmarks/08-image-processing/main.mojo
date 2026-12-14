from std.sys import argv
from std.collections import List
from std.memory import UnsafePointer
from std.algorithm import parallelize
from std.math import floor, sqrt


fn format_fixed(value: Float64, decimals: Int) -> String:
    var neg = value < 0.0
    var mag = -value if neg else value
    var scale = 1
    for _ in range(decimals):
        scale *= 10

    var int_part_f = floor(mag)
    var int_part = Int(int_part_f)
    var frac_part = Int(floor((mag - int_part_f) * Float64(scale) + 0.5))
    if frac_part >= scale:
        frac_part -= scale
        int_part += 1

    if int_part == 0 and frac_part == 0:
        neg = False

    var frac_str = String(frac_part)
    while len(frac_str) < decimals:
        frac_str = "0" + frac_str

    var prefix = "-" if neg else ""
    return prefix + String(int_part) + "." + frac_str


fn is_pnm_space(b: UInt8) -> Bool:
    return b == 32 or b == 9 or b == 10 or b == 13


fn clamp_int(v: Int, lo: Int, hi: Int) -> Int:
    if v < lo:
        return lo
    if v > hi:
        return hi
    return v


fn parse_p6_header(
    raw: List[UInt8],
) raises -> Tuple[Int, Int, Int]:
    var n = len(raw)
    var i = 0
    var tokens = List[String]()
    while len(tokens) < 4 and i < n:
        while i < n and is_pnm_space(raw[i]):
            i += 1
        if i < n and raw[i] == 35:  # '#'
            while i < n and raw[i] != 10:
                i += 1
            continue
        var start = i
        var tok = String()
        while i < n and not is_pnm_space(raw[i]) and raw[i] != 35:
            tok += chr(Int(raw[i]))
            i += 1
        if i > start:
            tokens.append(tok)

    if len(tokens) < 4 or tokens[0] != "P6":
        raise Error("Invalid P6 PPM header")

    var width = atol(tokens[1])
    var height = atol(tokens[2])
    var maxval = atol(tokens[3])
    if maxval != 255:
        raise Error("Unsupported maxval")
    return (width, height, i + 1)


fn main() raises:
    var args = argv()
    if len(args) < 5:
        raise Error(
            "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]"
        )

    var input_path = String(args[1])
    var output_path = String(args[2])
    var out_w = atol(args[3])
    var out_h = atol(args[4])
    var workers = 1
    if len(args) > 5:
        workers = atol(args[5])
    if workers < 1:
        workers = 1

    var raw: List[UInt8]
    with open(input_path, "r") as handle:
        raw = handle.read_bytes()

    var hdr = parse_p6_header(raw)
    var in_w = hdr[0]
    var in_h = hdr[1]
    var data_offset = hdr[2]
    var in_count = in_w * in_h
    if len(raw) < data_offset + in_count * 3:
        raise Error("Truncated P6 pixel payload")

    var gray = UnsafePointer[Float64].alloc(in_count)
    for i in range(in_count):
        var p = data_offset + i * 3
        gray[i] = (
            0.299 * Float64(raw[p])
            + 0.587 * Float64(raw[p + 1])
            + 0.114 * Float64(raw[p + 2])
        )

    var out_count = out_w * out_h
    var num_workers = workers if workers < out_h else out_h
    if num_workers < 1:
        num_workers = 1

    var resized = UnsafePointer[Float64].alloc(out_count)

    @parameter
    fn resize_row(dy: Int):
        var sy = (
            Float64(dy) * Float64(in_h - 1) / Float64(out_h - 1)
            if out_h > 1
            else 0.0
        )
        var y0 = Int(floor(sy))
        var y1 = y0 + 1
        if y1 > in_h - 1:
            y1 = in_h - 1
        var fy = sy - Float64(y0)
        var row_off = dy * out_w
        for dx in range(out_w):
            var sx = (
                Float64(dx) * Float64(in_w - 1) / Float64(out_w - 1)
                if out_w > 1
                else 0.0
            )
            var x0 = Int(floor(sx))
            var x1 = x0 + 1
            if x1 > in_w - 1:
                x1 = in_w - 1
            var fx = sx - Float64(x0)
            var v00 = gray[y0 * in_w + x0]
            var v10 = gray[y0 * in_w + x1]
            var v01 = gray[y1 * in_w + x0]
            var v11 = gray[y1 * in_w + x1]
            resized[row_off + dx] = (
                (1.0 - fx) * (1.0 - fy) * v00
                + fx * (1.0 - fy) * v10
                + (1.0 - fx) * fy * v01
                + fx * fy * v11
            )

    parallelize[resize_row](out_h, num_workers)

    var blurred = UnsafePointer[Float64].alloc(out_count)
    var max_x = out_w - 1
    var max_y = out_h - 1

    @parameter
    fn blur_row(y: Int):
        var weights = InlineArray[Float64, 5](1.0, 4.0, 6.0, 4.0, 1.0)
        var row_off = y * out_w
        for x in range(out_w):
            var acc: Float64 = 0.0
            for ky in range(-2, 3):
                var sy = clamp_int(y + ky, 0, max_y)
                var wy = weights[ky + 2]
                var src_off = sy * out_w
                for kx in range(-2, 3):
                    var sx = clamp_int(x + kx, 0, max_x)
                    acc += resized[src_off + sx] * wy * weights[kx + 2]
            blurred[row_off + x] = acc / 256.0

    parallelize[blur_row](out_h, num_workers)

    var edges = UnsafePointer[Float64].alloc(out_count)

    @parameter
    fn sobel_row(y: Int):
        var ym1 = clamp_int(y - 1, 0, max_y) * out_w
        var y0 = y * out_w
        var yp1 = clamp_int(y + 1, 0, max_y) * out_w
        for x in range(out_w):
            var xm1 = clamp_int(x - 1, 0, max_x)
            var xp1 = clamp_int(x + 1, 0, max_x)
            var gx = (
                -blurred[ym1 + xm1]
                + blurred[ym1 + xp1]
                - 2.0 * blurred[y0 + xm1]
                + 2.0 * blurred[y0 + xp1]
                - blurred[yp1 + xm1]
                + blurred[yp1 + xp1]
            )
            var gy = (
                -blurred[ym1 + xm1]
                - 2.0 * blurred[ym1 + x]
                - blurred[ym1 + xp1]
                + blurred[yp1 + xm1]
                + 2.0 * blurred[yp1 + x]
                + blurred[yp1 + xp1]
            )
            edges[y0 + x] = sqrt(gx * gx + gy * gy)

    parallelize[sobel_row](out_h, num_workers)

    var min_v = edges[0]
    var max_v = edges[0]
    for i in range(1, out_count):
        var v = edges[i]
        if v < min_v:
            min_v = v
        if v > max_v:
            max_v = v

    var header = "P5\n" + String(out_w) + " " + String(out_h) + "\n255\n"
    var hdr_bytes = header.as_bytes()
    var out_bytes = List[UInt8](capacity=len(hdr_bytes) + out_count)
    for i in range(len(hdr_bytes)):
        out_bytes.append(hdr_bytes[i])

    var span = max_v - min_v
    var min_byte = 255
    var max_byte = 0
    var pixel_sum: UInt64 = 0

    for i in range(out_count):
        var val = 0
        if span >= 1e-12:
            var scaled = Int(floor((edges[i] - min_v) * 255.0 / span + 0.5))
            val = clamp_int(scaled, 0, 255)
        out_bytes.append(UInt8(val))
        if val < min_byte:
            min_byte = val
        if val > max_byte:
            max_byte = val
        pixel_sum += UInt64(val)

    gray.free()
    resized.free()
    blurred.free()
    edges.free()

    with open(output_path, "w") as out_handle:
        out_handle.write_bytes(Span(out_bytes))

    var mean = Float64(pixel_sum) / Float64(out_count)
    print(
        "dimensions "
        + String(out_w)
        + "x"
        + String(out_h)
        + " min "
        + String(min_byte)
        + " max "
        + String(max_byte)
        + " mean "
        + format_fixed(mean, 4)
        + " sum "
        + String(pixel_sum)
    )
