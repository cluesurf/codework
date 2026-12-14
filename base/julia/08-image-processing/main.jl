using Printf

@inline function clamp_int(v::Int, lo::Int, hi::Int)::Int
    return v < lo ? lo : (v > hi ? hi : v)
end

function parse_p6_header(buf::Vector{UInt8})::Tuple{Int, Int, Int}
    len = length(buf)
    i = 1
    tokens = String[]
    while length(tokens) < 4 && i <= len
        while i <= len && (buf[i] == 32 || buf[i] == 9 || buf[i] == 10 || buf[i] == 13)
            i += 1
        end
        if i <= len && buf[i] == 35
            while i <= len && buf[i] != 10
                i += 1
            end
            continue
        end
        start = i
        while i <= len && buf[i] != 32 && buf[i] != 9 && buf[i] != 10 && buf[i] != 13 && buf[i] != 35
            i += 1
        end
        if i > start
            push!(tokens, String(buf[start:(i - 1)]))
        end
    end
    if length(tokens) < 4 || tokens[1] != "P6" || parse(Int, tokens[4]) != 255
        error("Expected binary P6 PPM with maxval 255")
    end
    return (parse(Int, tokens[2]), parse(Int, tokens[3]), i + 1)
end

function main()
    if length(ARGS) < 4
        println(stderr, "Usage: main.jl <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
        exit(1)
    end

    input_path = ARGS[1]
    output_path = ARGS[2]
    out_w = parse(Int, ARGS[3])
    out_h = parse(Int, ARGS[4])

    raw = read(input_path)
    in_w, in_h, offset = parse_p6_header(raw)
    in_pixels = in_w * in_h

    gray = Vector{Float64}(undef, in_pixels)
    p = offset
    @inbounds for idx in 1:in_pixels
        gray[idx] = 0.299 * raw[p] + 0.587 * raw[p + 1] + 0.114 * raw[p + 2]
        p += 3
    end

    out_pixels = out_w * out_h
    resized = Vector{Float64}(undef, out_pixels)

    x0s = Vector{Int}(undef, out_w)
    x1s = Vector{Int}(undef, out_w)
    fxs = Vector{Float64}(undef, out_w)
    om_fxs = Vector{Float64}(undef, out_w)

    @inbounds for dx in 0:(out_w - 1)
        sx = out_w > 1 ? (dx * (in_w - 1)) / (out_w - 1) : 0.0
        x0 = floor(Int, sx)
        x1 = x0 + 1 < in_w ? x0 + 1 : in_w - 1
        fx = sx - x0
        x0s[dx + 1] = x0
        x1s[dx + 1] = x1
        fxs[dx + 1] = fx
        om_fxs[dx + 1] = 1.0 - fx
    end

    @inbounds for dy in 0:(out_h - 1)
        sy = out_h > 1 ? (dy * (in_h - 1)) / (out_h - 1) : 0.0
        y0 = floor(Int, sy)
        y1 = y0 + 1 < in_h ? y0 + 1 : in_h - 1
        fy = sy - y0
        om_fy = 1.0 - fy
        row0 = y0 * in_w
        row1 = y1 * in_w
        dst_row = dy * out_w
        for dx in 1:out_w
            x0 = x0s[dx]
            x1 = x1s[dx]
            fx = fxs[dx]
            om_fx = om_fxs[dx]
            resized[dst_row + dx] =
                om_fx * om_fy * gray[row0 + x0 + 1] +
                fx * om_fy * gray[row0 + x1 + 1] +
                om_fx * fy * gray[row1 + x0 + 1] +
                fx * fy * gray[row1 + x1 + 1]
        end
    end

    xm2 = [clamp_int(x - 2, 0, out_w - 1) + 1 for x in 0:(out_w - 1)]
    xm1 = [clamp_int(x - 1, 0, out_w - 1) + 1 for x in 0:(out_w - 1)]
    xp1 = [clamp_int(x + 1, 0, out_w - 1) + 1 for x in 0:(out_w - 1)]
    xp2 = [clamp_int(x + 2, 0, out_w - 1) + 1 for x in 0:(out_w - 1)]

    horiz = Vector{Float64}(undef, out_pixels)
    @inbounds for y in 0:(out_h - 1)
        row = y * out_w
        for x in 1:out_w
            horiz[row + x] =
                resized[row + xm2[x]] +
                4.0 * resized[row + xm1[x]] +
                6.0 * resized[row + x] +
                4.0 * resized[row + xp1[x]] +
                resized[row + xp2[x]]
        end
    end

    blurred = Vector{Float64}(undef, out_pixels)
    inv_256 = 1.0 / 256.0
    @inbounds for y in 0:(out_h - 1)
        ym2 = clamp_int(y - 2, 0, out_h - 1) * out_w
        ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
        y0 = y * out_w
        yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
        yp2 = clamp_int(y + 2, 0, out_h - 1) * out_w
        for x in 1:out_w
            blurred[y0 + x] = (
                horiz[ym2 + x] +
                4.0 * horiz[ym1 + x] +
                6.0 * horiz[y0 + x] +
                4.0 * horiz[yp1 + x] +
                horiz[yp2 + x]
            ) * inv_256
        end
    end

    edges = Vector{Float64}(undef, out_pixels)
    min_val = Inf
    max_val = -Inf
    @inbounds for y in 0:(out_h - 1)
        ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
        y0 = y * out_w
        yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
        for x in 1:out_w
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
            if mag < min_val
                min_val = mag
            end
            if mag > max_val
                max_val = mag
            end
        end
    end

    pixels = zeros(UInt8, out_pixels)
    span = max_val - min_val
    min_byte = 255
    max_byte = 0
    total = 0

    if span < 1e-12
        min_byte = 0
        max_byte = 0
    else
        scale = 255.0 / span
        @inbounds for i in 1:out_pixels
            val = floor(Int, (edges[i] - min_val) * scale + 0.5)
            val = clamp_int(val, 0, 255)
            pixels[i] = UInt8(val)
            if val < min_byte
                min_byte = val
            end
            if val > max_byte
                max_byte = val
            end
            total += val
        end
    end

    open(output_path, "w") do io
        write(io, "P5\n$(out_w) $(out_h)\n255\n")
        write(io, pixels)
    end

    mean_val = total / out_pixels
    @printf("dimensions %dx%d min %d max %d mean %.4f sum %d\n", out_w, out_h, min_byte, max_byte, mean_val, total)
end

main()
