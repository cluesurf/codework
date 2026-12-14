constant MAX_RETRIES = 3

function totalAttempts pExtra
   return MAX_RETRIES + pExtra
end totalAttempts

-- totalAttempts(2) evaluates to 5
