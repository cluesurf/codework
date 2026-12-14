scalar MAX_RETRIES = 3

capture program drop total_attempts
program define total_attempts, rclass
    args extra
    return scalar attempts = MAX_RETRIES + `extra'
end

total_attempts 2
display r(attempts)
