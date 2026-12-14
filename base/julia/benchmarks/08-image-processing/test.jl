using Printf

include(joinpath(@__DIR__, "code.jl"))

function main()
    if length(ARGS) < 4
        println(stderr, "Usage: test.jl <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
        exit(1)
    end

    input_path = ARGS[1]
    output_path = ARGS[2]
    out_w = parse(Int, ARGS[3])
    out_h = parse(Int, ARGS[4])
    workers = length(ARGS) >= 5 ? max(1, parse(Int, ARGS[5])) : 1

    raw = read(input_path)
    pixels, min_byte, max_byte, mean_val, total = process_image(raw, out_w, out_h, workers)

    open(output_path, "w") do io
        write(io, "P5\n$(out_w) $(out_h)\n255\n")
        write(io, pixels)
    end

    @printf("dimensions %dx%d min %d max %d mean %.4f sum %d\n", out_w, out_h, min_byte, max_byte, mean_val, total)
end

main()
