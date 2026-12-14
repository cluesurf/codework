// SwiftSyntax MacroExpansionContext.makeUniqueName("temp") ensures the macro's
// temporary variable never collides with the caller's `temp` binding.
@freestanding(expression)
macro hygienicSwap<T>(_ a: inout T, _ b: inout T) = #externalMacro(
    module: "SwapMacros",
    type: "HygienicSwapMacro"
)

func swapCallerVariables() -> (Int, Int) {
    var temp = 10
    var other = 25
    // #hygienicSwap(&temp, &other) expands with a compiler-unique local name.
    swap(&temp, &other)
    return (temp, other)
}

print(swapCallerVariables())
