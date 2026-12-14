// Record coverage: swift test --enable-code-coverage
// Inspect report: llvm-cov report .build/debug/AppPackageTests.xctest
func classify(_ n: Int) -> String {
    if n >= 0 {
        return "positive"
    }
    return "negative"
}

func testPositiveBranch() {
    assert(classify(5) == "positive")
}

testPositiveBranch()
print(classify(5))
