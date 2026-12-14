function process(first_ok::Bool, second_ok::Bool)::String
    status = "ok"
    if !first_ok
        status = "err1"
        @goto cleanup
    end
    if !second_ok
        status = "err2"
        @goto cleanup
    end
    @label cleanup
    return status * "+cleaned"
end

println(process(true, true))
println(process(false, true))
