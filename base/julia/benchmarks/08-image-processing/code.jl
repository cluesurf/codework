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

@inline function resize_row!(
    resized::Vector{Float64},
    gray::Vector{Float64},
    x0s::Vector{Int},
    x1s::Vector{Int},
    fxs::Vector{Float64},
    om_fxs::Vector{Float64},
    in_w::Int,
    in_h::Int,
    out_w::Int,
    out_h::Int,
    dy::Int,
)
    @inbounds begin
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
end

@inline function blur_row!(
    blurred::Vector{Float64},
    resized::Vector{Float64},
    out_w::Int,
    out_h::Int,
    y::Int,
)
    weights = (1.0, 4.0, 6.0, 4.0, 1.0)
    out_row = y * out_w
    @inbounds for x in 0:(out_w - 1)
        acc = 0.0
        for ky in -2:2
            sy = clamp_int(y + ky, 0, out_h - 1) * out_w
            wy = weights[ky + 3]
            for kx in -2:2
                sx = clamp_int(x + kx, 0, out_w - 1)
                acc += resized[sy + sx + 1] * wy * weights[kx + 3]
            end
        end
        blurred[out_row + x + 1] = acc / 256.0
    end
end

@inline function sobel_row!(
    edges::Vector{Float64},
    blurred::Vector{Float64},
    xm1::Vector{Int},
    xp1::Vector{Int},
    out_w::Int,
    out_h::Int,
    y::Int,
)
    ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
    y0 = y * out_w
    yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
    @inbounds for x in 1:out_w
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
        edges[y0 + x] = sqrt(gx * gx + gy * gy)
    end
end

function process_image(raw::Vector{UInt8}, out_w::Int, out_h::Int, workers::Int = 1)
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

    use_threads = workers > 1 && Threads.nthreads() > 1

    if use_threads
        Threads.@threads for dy in 0:(out_h - 1)
            resize_row!(resized, gray, x0s, x1s, fxs, om_fxs, in_w, in_h, out_w, out_h, dy)
        end
    else
        for dy in 0:(out_h - 1)
            resize_row!(resized, gray, x0s, x1s, fxs, om_fxs, in_w, in_h, out_w, out_h, dy)
        end
    end

    blurred = Vector{Float64}(undef, out_pixels)
    if use_threads
        Threads.@threads for y in 0:(out_h - 1)
            blur_row!(blurred, resized, out_w, out_h, y)
        end
    else
        for y in 0:(out_h - 1)
            blur_row!(blurred, resized, out_w, out_h, y)
        end
    end

    xm1 = [clamp_int(x - 1, 0, out_w - 1) + 1 for x in 0:(out_w - 1)]
    xp1 = [clamp_int(x + 1, 0, out_w - 1) + 1 for x in 0:(out_w - 1)]

    edges = Vector{Float64}(undef, out_pixels)
    if use_threads
        Threads.@threads for y in 0:(out_h - 1)
            sobel_row!(edges, blurred, xm1, xp1, out_w, out_h, y)
        end
    else
        for y in 0:(out_h - 1)
            sobel_row!(edges, blurred, xm1, xp1, out_w, out_h, y)
        end
    end

    min_val = Inf
    max_val = -Inf
    @inbounds for i in 1:out_pixels
        mag = edges[i]
        if mag < min_val
            min_val = mag
        end
        if mag > max_val
            max_val = mag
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

    mean_val = total / out_pixels
    return (pixels, min_byte, max_byte, mean_val, total)
end
