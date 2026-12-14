import ballerina/test;

// Execute inline tests with the built-in test runner: bal test
function add(int a, int b) returns int {
    return a + b;
}

@test:Config {}
function testAddsIntegers() {
    test:assertEquals(add(2, 3), 5);
}
