isReady: bool = True
hasError: bool = False

assert (isReady and not hasError) == True
assert (not isReady or hasError) == False
assert (False or (3 > 5)) == False
assert typeof(True) == "bool"
# invalidFlag: bool = 1  # compile error: expected bool, got int
