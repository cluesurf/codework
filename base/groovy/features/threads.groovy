int threadedSum(List<Integer> left, List<Integer> right) {
    int[] partials = new int[2]
    Thread first = Thread.start { partials[0] = left.sum() as int }
    Thread second = Thread.start { partials[1] = right.sum() as int }
    first.join()
    second.join()
    return partials[0] + partials[1]
}

assert threadedSum([1, 2, 3], [4, 5, 6]) == 21
println threadedSum([1, 2, 3], [4, 5, 6])
