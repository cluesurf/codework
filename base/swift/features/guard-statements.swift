func parseUsername(_ raw: String) -> String? {
    guard !raw.isEmpty else {
        return nil
    }
    return "@\(raw)"
}

print(parseUsername("ada") ?? "none")
print(parseUsername("") ?? "none")
