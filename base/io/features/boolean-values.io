isReady := true
hasError := false

canRun := isReady and (hasError not)
failed := (isReady not) or hasError
checkRange := false or (3 > 5)
integerEqualsBoolean := (1 == true)

list(canRun, failed, checkRange, integerEqualsBoolean) println // list(true, false, false, false)
