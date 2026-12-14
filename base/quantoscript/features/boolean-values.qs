isReady = true
hasError = false

canRun = isReady && !hasError
blocked = !isReady || hasError
strictBool = 1 == true

print(canRun)
print(blocked)
print(strictBool)
