program boolDemo
logical isReady, hasError, canRun, hasFailed
isReady = .true.
hasError = .false.
canRun = isReady & !hasError
hasFailed = !isReady | hasError
write(*, *) canRun, hasFailed
end
