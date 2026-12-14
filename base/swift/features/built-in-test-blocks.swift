import Testing

func add(_ a: Int, _ b: Int) -> Int {
    a + b
}

@Test("adds integers")
func addsIntegers() {
    #expect(add(2, 3) == 5)
}
