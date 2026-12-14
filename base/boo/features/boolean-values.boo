isReady as bool = true
hasError as bool = false

canProceed = isReady and not hasError
isBlocked = (not isReady) or hasError
comparison = false or (3 > 5)
isBoolType = (typeof(bool) == isReady.GetType())

print("canProceed=$(canProceed)")  # True
print("isBlocked=$(isBlocked)")    # False
print("comparison=$(comparison)")  # False
print("isBoolType=$(isBoolType)")  # True
# strictFlag as bool = 1  # compile error: int cannot be assigned to bool
