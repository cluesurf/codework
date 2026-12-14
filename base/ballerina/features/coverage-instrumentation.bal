import ballerina/test;

// Run with built-in coverage: bal test --code-coverage
// Positive branch records 1 hit; negative branch records 0 hits.
function classify(int n) returns string {
    if n >= 0 {
        return "positive";
    }
    return "negative";
}

@test:Config {}
function testClassifyPositive() {
    test:assertEquals(classify(5), "positive");
}
