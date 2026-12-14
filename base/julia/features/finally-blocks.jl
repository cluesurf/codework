function run_with_cleanup!(should_fail::Bool, log::Vector{String})
    push!(log, "open")
    try
        if should_fail
            error("operation failed")
        end
    finally
        push!(log, "closed")
    end
end

normal_log = String[]
run_with_cleanup!(false, normal_log)
println("normal -> ", normal_log)

failed_log = String[]
try
    run_with_cleanup!(true, failed_log)
catch
end
println("failed -> ", failed_log)
