int readAt(int[] numbers, int index) {
    return numbers[index]
}

int[] numbers = [10, 20, 30] as int[]
assert readAt(numbers, 2) == 30
try {
    readAt(numbers, 5)
    assert false
} catch (ArrayIndexOutOfBoundsException error) {
    println "bounds error: ${error.message}"
}
