const MAX_RETRIES : int := 3

function totalAttempts (extra : int) : int
    result MAX_RETRIES + extra
end totalAttempts

put totalAttempts (2)
