set isReady to true
set hasError to false
set canRun to isReady and (not hasError)
set hasProblem to (not isReady) or hasError
try
    if 1 then set coerced to true
on error
    set coerced to false
end try
return {canRun, hasProblem, coerced}
