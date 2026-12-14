int sumThree(int first, int second, int third) {
    return first + second + third
}

def numbers = [4, 5, 6]
assert sumThree(*numbers) == 15
assert sumThree(*[10, -3, 2]) == 9
println([sumThree(*numbers), sumThree(*[10, -3, 2])])
