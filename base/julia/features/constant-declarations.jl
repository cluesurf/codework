const MAX_RETRIES = 3

total_attempts(extra::Int)::Int = MAX_RETRIES + extra

println("total_attempts(2) -> ", total_attempts(2))
