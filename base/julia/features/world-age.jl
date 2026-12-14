function dynamic_helper end

function run_dynamic()
    Core.eval(@__MODULE__, :(dynamic_helper() = 42))
    direct_status = try
        dynamic_helper()
    catch error
        typeof(error)
    end
    latest_value = Base.invokelatest(dynamic_helper)
    return (direct_status, latest_value)
end

println(run_dynamic())
