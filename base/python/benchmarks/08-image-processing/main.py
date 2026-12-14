import math
import sys


def clamp_int(value: int, lo: int, hi: int) -> int:
    if value < lo:
        return lo
    if value > hi:
        return hi
    return value


def parse_p6_header(buf: bytes) -> tuple[int, int, int]:
    length = len(buf)
    i = 0
    tokens: list[bytes] = []
    while len(tokens) < 4 and i < length:
        while i < length and buf[i] in (32, 9, 10, 13):
            i += 1
        if i < length and buf[i] == 35:
            while i < length and buf[i] != 10:
                i += 1
            continue
        start = i
        while i < length and buf[i] not in (32, 9, 10, 13, 35):
            i += 1
        if i > start:
            tokens.append(buf[start:i])

    if len(tokens) < 4 or tokens[0] != b"P6" or int(tokens[3]) != 255:
        raise ValueError("Expected binary P6 PPM with maxval 255")

    return int(tokens[1]), int(tokens[2]), i + 1


def main() -> None:
    if len(sys.argv) < 5:
        sys.stderr.write(
            "Usage: main.py <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n"
        )
        sys.exit(1)

    input_path = sys.argv[1]
    output_path = sys.argv[2]
    out_w = int(sys.argv[3])
    out_h = int(sys.argv[4])

    with open(input_path, "rb") as handle:
        raw = handle.read()

    in_w, in_h, offset = parse_p6_header(raw)
    in_pixels = in_w * in_h

    gray = [0.0] * in_pixels
    p = offset
    for i in range(in_pixels):
        gray[i] = 0.299 * raw[p] + 0.587 * raw[p + 1] + 0.114 * raw[p + 2]
        p += 3

    out_pixels = out_w * out_h
    resized = [0.0] * out_pixels
    sx_info = []
    for dx in range(out_w):
        sx = (dx * (in_w - 1)) / (out_w - 1) if out_w > 1 else 0.0
        x0 = math.floor(sx)
        x1 = x0 + 1 if x0 + 1 < in_w else in_w - 1
        fx = sx - x0
        sx_info.append((x0, x1, 1.0 - fx, fx))

    for dy in range(out_h):
        sy = (dy * (in_h - 1)) / (out_h - 1) if out_h > 1 else 0.0
        y0 = math.floor(sy)
        y1 = y0 + 1 if y0 + 1 < in_h else in_h - 1
        fy = sy - y0
        one_m_fy = 1.0 - fy
        row0 = y0 * in_w
        row1 = y1 * in_w
        dst_row = dy * out_w
        for dx, (x0, x1, one_m_fx, fx) in enumerate(sx_info):
            resized[dst_row + dx] = (
                one_m_fx * one_m_fy * gray[row0 + x0]
                + fx * one_m_fy * gray[row0 + x1]
                + one_m_fx * fy * gray[row1 + x0]
                + fx * fy * gray[row1 + x1]
            )

    # Separable 5x5 Gaussian blur: outer product of [1, 4, 6, 4, 1] / 256.0
    xm2 = [clamp_int(x - 2, 0, out_w - 1) for x in range(out_w)]
    xm1 = [clamp_int(x - 1, 0, out_w - 1) for x in range(out_w)]
    xp1 = [clamp_int(x + 1, 0, out_w - 1) for x in range(out_w)]
    xp2 = [clamp_int(x + 2, 0, out_w - 1) for x in range(out_w)]

    horiz = [0.0] * out_pixels
    for y in range(out_h):
        row = y * out_w
        for x in range(out_w):
            horiz[row + x] = (
                resized[row + xm2[x]]
                + 4.0 * resized[row + xm1[x]]
                + 6.0 * resized[row + x]
                + 4.0 * resized[row + xp1[x]]
                + resized[row + xp2[x]]
            )

    blurred = [0.0] * out_pixels
    inv_256 = 1.0 / 256.0
    for y in range(out_h):
        ym2 = clamp_int(y - 2, 0, out_h - 1) * out_w
        ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
        y0 = y * out_w
        yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
        yp2 = clamp_int(y + 2, 0, out_h - 1) * out_w
        for x in range(out_w):
            blurred[y0 + x] = (
                horiz[ym2 + x]
                + 4.0 * horiz[ym1 + x]
                + 6.0 * horiz[y0 + x]
                + 4.0 * horiz[yp1 + x]
                + horiz[yp2 + x]
            ) * inv_256

    edges = [0.0] * out_pixels
    hypot = math.hypot
    min_val = math.inf
    max_val = -math.inf
    for y in range(out_h):
        ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
        y0 = y * out_w
        yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
        for x in range(out_w):
            l = xm1[x]
            r = xp1[x]
            tl = blurred[ym1 + l]
            tc = blurred[ym1 + x]
            tr = blurred[ym1 + r]
            ml = blurred[y0 + l]
            mr = blurred[y0 + r]
            bl = blurred[yp1 + l]
            bc = blurred[yp1 + x]
            br = blurred[yp1 + r]
            gx = -tl + tr - 2.0 * ml + 2.0 * mr - bl + br
            gy = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br
            mag = hypot(gx, gy)
            edges[y0 + x] = mag
            if mag < min_val:
                min_val = mag
            if mag > max_val:
                max_val = mag

    pixels = bytearray(out_pixels)
    span = max_val - min_val
    floor = math.floor
    min_byte = 255
    max_byte = 0
    total = 0

    if span < 1e-12:
        min_byte = 0
        max_byte = 0
    else:
        scale = 255.0 / span
        for i in range(out_pixels):
            val = floor((edges[i] - min_val) * scale + 0.5)
            if val < 0:
                val = 0
            elif val > 255:
                val = 255
            pixels[i] = val
            if val < min_byte:
                min_byte = val
            if val > max_byte:
                max_byte = val
            total += val

    header = f"P5\n{out_w} {out_h}\n255\n".encode("ascii")
    with open(output_path, "wb") as handle:
        handle.write(header)
        handle.write(pixels)

    mean = total / out_pixels
    print(f"dimensions {out_w}x{out_h} min {min_byte} max {max_byte} mean {mean:.4f} sum {total}")


if __name__ == "__main__":
    main()
