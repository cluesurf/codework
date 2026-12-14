using Sockets

function url_encode(str::AbstractString)::String
    io = IOBuffer()
    for b in codeunits(str)
        if (0x41 <= b <= 0x5a) || (0x61 <= b <= 0x7a) || (0x30 <= b <= 0x39) ||
           b == UInt8('-') || b == UInt8('_') || b == UInt8('.') || b == UInt8('~')
            write(io, b)
        else
            print(io, '%', uppercase(string(b, base = 16, pad = 2)))
        end
    end
    return String(take!(io))
end

function decode_chunked(body::AbstractString)::String
    io = IOBuffer()
    pos = 1
    len = ncodeunits(body)
    while pos <= len
        rng = findnext("\r\n", body, pos)
        rng === nothing && break
        size_line = strip(body[pos:(first(rng) - 1)])
        semi = findfirst(';', size_line)
        size_hex = semi === nothing ? size_line : strip(size_line[1:(semi - 1)])
        size = tryparse(Int, size_hex, base = 16)
        (size === nothing || size == 0) && break
        data_start = last(rng) + 1
        data_end = min(len, data_start + size - 1)
        write(io, SubString(body, data_start, data_end))
        pos = data_start + size + 2
    end
    return String(take!(io))
end

function parse_http_response(job_id::String, raw::String)::Tuple{String, Symbol, Int}
    m = match(r"^HTTP/\d+\.\d+\s+(\d+)", raw)
    if m === nothing
        return (job_id, :timeout, 0)
    end
    code = parse(Int, m.captures[1])
    if code != 200
        return (job_id, :http_error, code)
    end
    sep = findfirst("\r\n\r\n", raw)
    headers = sep === nothing ? "" : lowercase(raw[1:(first(sep) - 1)])
    body = sep === nothing ? "" : raw[(last(sep) + 1):end]
    if occursin(r"transfer-encoding:\s*chunked", headers)
        body = decode_chunked(body)
    end
    val = tryparse(Int, strip(body))
    if val === nothing
        return (job_id, :timeout, 0)
    end
    return (job_id, :ok, val)
end

function run_job(host::String, port::Int, job_id::String, timeout_ms::Int)::Tuple{String, Symbol, Int}
    sock_ref = Ref{Union{TCPSocket, Nothing}}(nothing)
    timed_out = Ref(false)
    timer = Timer(max(1, timeout_ms) / 1000.0) do _
        timed_out[] = true
        s = sock_ref[]
        if s !== nothing
            try
                close(s)
            catch
            end
        end
    end

    try
        sock = connect(host, port)
        if timed_out[]
            close(timer)
            try
                close(sock)
            catch
            end
            return (job_id, :timeout, 0)
        end
        sock_ref[] = sock
        if timed_out[]
            close(timer)
            try
                close(sock)
            catch
            end
            return (job_id, :timeout, 0)
        end
        req = "GET /job/$(url_encode(job_id)) HTTP/1.1\r\nHost: $host:$port\r\nConnection: close\r\n\r\n"
        write(sock, req)
        raw = read(sock, String)
        close(timer)
        try
            close(sock)
        catch
        end
        if timed_out[]
            return (job_id, :timeout, 0)
        end
        return parse_http_response(job_id, raw)
    catch
        close(timer)
        s = sock_ref[]
        if s !== nothing
            try
                close(s)
            catch
            end
        end
        return (job_id, :timeout, 0)
    end
end

function run_tasks(host::String, port::Int, jobs::Vector{Tuple{String, Int}}, concurrency::Int)::Vector{Tuple{String, Symbol, Int}}
    results = Vector{Tuple{String, Symbol, Int}}(undef, length(jobs))
    sem = Base.Semaphore(concurrency)

    @sync for idx in eachindex(jobs)
        job_id, timeout_ms = jobs[idx]
        Base.acquire(sem)
        @async begin
            try
                results[idx] = run_job(host, port, job_id, timeout_ms)
            finally
                Base.release(sem)
            end
        end
    end

    sort!(results, by = item -> item[1])
    return results
end
