// Macro plugin declaration compiled via SwiftSyntax:
@attached(body)
macro doubleResult() = #externalMacro(
    module: "DemoMacros",
    type: "DoubleResultMacro"
)

@doubleResult
func add(_ a: Int, _ b: Int) -> Int {
    a + b
}

// Expanded at compile time so add(3, 4) -> 14 and add(5, 0) -> 10.
