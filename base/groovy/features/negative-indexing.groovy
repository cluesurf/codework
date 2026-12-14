List<Integer> tailPair(List<Integer> items) {
    return [items[-1], items[-2]]
}

assert tailPair([10, 20, 30, 40, 50]) == [50, 40]
println tailPair([10, 20, 30, 40, 50])
