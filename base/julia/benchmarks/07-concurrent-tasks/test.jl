include(joinpath(@__DIR__, "code.jl"))

function main()
    if length(ARGS) < 3
        println(stderr, "Usage: test.jl <base_url> <jobs_file> <concurrency>")
        exit(1)
    end

    base_url = rstrip(ARGS[1], '/')
    jobs_path = ARGS[2]
    concurrency = max(1, parse(Int, ARGS[3]))

    m = match(r"^http://([^:/]+)(?::(\d+))?", base_url)
    if m === nothing
        println(stderr, "Unsupported base URL: $base_url")
        exit(1)
    end
    host = String(m.captures[1])
    port = m.captures[2] === nothing ? 80 : parse(Int, m.captures[2])

    jobs = Tuple{String, Int}[]
    for raw in eachline(jobs_path)
        line = strip(raw)
        if isempty(line) || startswith(line, "#")
            continue
        end
        parts = split(line)
        if length(parts) >= 2
            push!(jobs, (String(parts[1]), parse(Int, parts[2])))
        end
    end

    results = run_tasks(host, port, jobs, concurrency)

    completed = 0
    failed = 0
    checksum = 0
    io = IOBuffer()
    for (job_id, status, detail) in results
        if status === :ok
            completed += 1
            checksum += detail
            println(io, "$job_id ok $detail")
        elseif status === :http_error
            failed += 1
            println(io, "$job_id http_error $detail")
        else
            failed += 1
            println(io, "$job_id timeout")
        end
    end
    println(io, "completed $completed failed $failed checksum $checksum")
    print(stdout, String(take!(io)))
end

main()
