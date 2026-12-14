fn sum-three {|first second third|
    put (+ $first $second $third)
}

var numbers = [4 5 6]
put (sum-three $@numbers)
