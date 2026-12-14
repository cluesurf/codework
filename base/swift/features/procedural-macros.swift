// SwiftSyntax MemberMacro parses stored fields and emits getX() and getY().
@attached(member, names: arbitrary)
macro MakeGetters() = #externalMacro(
    module: "GetterMacros",
    type: "MakeGettersMacro"
)

@MakeGetters
struct Point {
    let x: Int
    let y: Int
}

// Expanded at compile time so Point(x: 3, y: 8).getX() -> 3 and .getY() -> 8.
