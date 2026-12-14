function record_ping()::Nothing
    return nothing
end

function verify_unit()::Bool
    done = record_ping()
    return done === nothing && typeof(done) === Nothing
end

println("verify_unit() -> ", verify_unit())
