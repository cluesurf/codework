const DEFAULT_REQUEST_ID = "none"

function current_request_id()
    return get(task_local_storage(), :request_id, DEFAULT_REQUEST_ID)
end

function spawn_with_locals(work::Function)
    inherited = copy(task_local_storage())
    return @async begin
        merge!(task_local_storage(), inherited)
        work()
    end
end

child_value = task_local_storage(:request_id, "req-42") do
    child = spawn_with_locals(current_request_id)
    fetch(child)
end

sibling_value = fetch(@async current_request_id())

println("child -> ", child_value)
println("sibling -> ", sibling_value)
