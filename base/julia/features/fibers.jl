function run_two_step_fiber()::Vector{String}
    handoff = Channel{String}(0)
    fiber = @task begin
        put!(handoff, "step1")
        put!(handoff, "step2")
    end
    schedule(fiber)
    first_step = take!(handoff)
    second_step = take!(handoff)
    return [first_step, second_step]
end

println(run_two_step_fiber())
