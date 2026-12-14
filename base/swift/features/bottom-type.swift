func fail(_ message: String) -> Never {
    fatalError(message)
}

func requirePositive(_ n: Int) -> Int {
    if n > 0 {
        return n
    } else {
        fail("expected positive integer, got \(n)")
    }
}

print(requirePositive(8))
// requirePositive(-1) diverges via Never.
