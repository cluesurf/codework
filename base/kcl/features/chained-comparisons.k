inRange = lambda score: int -> bool {
    0 < score <= 100
}

assert inRange(50) == True
assert inRange(0) == False
assert inRange(100) == True
