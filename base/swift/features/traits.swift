protocol Summarizable {
    func summary() -> String
}

struct Article: Summarizable {
    let title: String

    func summary() -> String {
        "Article: \(title)"
    }
}

func printSummary<T: Summarizable>(_ item: T) -> String {
    item.summary()
}

print(printSummary(Article(title: "Notes")))
