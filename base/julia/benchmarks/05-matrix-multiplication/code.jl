function solve_matrix(text::AbstractString)
    tokens = split(text)
    n = parse(Int, tokens[1])
    count = n * n

    a = Vector{Float64}(undef, count)
    b = Vector{Float64}(undef, count)
    c = zeros(Float64, count)

    @inbounds for i in 1:count
        a[i] = parse(Float64, tokens[1 + i])
    end
    @inbounds for i in 1:count
        b[i] = parse(Float64, tokens[1 + count + i])
    end

    @inbounds for i in 0:(n - 1)
        i_row = i * n
        for k in 0:(n - 1)
            aik = a[i_row + k + 1]
            if aik == 0.0
                continue
            end
            k_row = k * n
            for j in 1:n
                c[i_row + j] += aik * b[k_row + j]
            end
        end
    end

    trace = 0.0
    @inbounds for i in 0:(n - 1)
        trace += c[i * n + i + 1]
    end
    total = sum(c)
    mid = div(n, 2)
    c00 = c[1]
    cmid = c[mid * n + mid + 1]
    clast = c[count]

    return (n, trace, total, c00, cmid, clast)
end
