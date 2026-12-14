@resultBuilder
struct StringListBuilder {
    static func buildBlock(_ parts: [String]...) -> [String] {
        parts.flatMap { $0 }
    }
    static func buildExpression(_ value: String) -> [String] { [value] }
    static func buildOptional(_ part: [String]?) -> [String] { part ?? [] }
}

func buildItems(includeBeta: Bool) -> [String] {
    @StringListBuilder func build() -> [String] {
        "alpha"
        if includeBeta {
            "beta"
        }
        "gamma"
    }
    return build()
}

print(buildItems(includeBeta: true), buildItems(includeBeta: false))
