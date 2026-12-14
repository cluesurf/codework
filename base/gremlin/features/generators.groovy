Iterator<Long> fibonacci() {
    long a = 0L
    long b = 1L
    return new Iterator<Long>() {
        boolean hasNext() { true }
        Long next() {
            long current = a
            long nextVal = a + b
            a = b
            b = nextVal
            return current
        }
    }
}

def firstSix = fibonacci().take(6).collect()
assert firstSix == [0L, 1L, 1L, 2L, 3L, 5L]
