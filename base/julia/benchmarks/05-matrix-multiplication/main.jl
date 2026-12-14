using Printf

function main()
    if length(ARGS) < 1
        println(stderr, "Usage: main.jl <input_file>")
        exit(1)
    end

    tokens = split(read(ARGS[1], String))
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

    println("size $n")
    @printf("trace %.6f\n", trace)
    @printf("sum %.6f\n", total)
    @printf("corners %.6f %.6f %.6f\n", c00, cmid, clast)
end

main()
