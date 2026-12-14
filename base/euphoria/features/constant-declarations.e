constant MAX_RETRIES = 3

function total_attempts(integer extra)
    return MAX_RETRIES + extra
end function

printf(1, "%d\n", {total_attempts(2)})
