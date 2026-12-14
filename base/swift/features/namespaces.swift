enum CSV {
    static func format(_ values: [String]) -> String {
        values.joined(separator: ",")
    }
}

enum TSV {
    static func format(_ values: [String]) -> String {
        values.joined(separator: "\t")
    }
}

print(CSV.format(["a", "b"]))
print(TSV.format(["a", "b"]))
