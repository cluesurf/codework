func findCity(_ code: String) -> String? {
    code == "BKY" ? "Berkeley" : nil
}

func cityOrUnknown(_ code: String) -> String {
    findCity(code) ?? "unknown"
}

print(cityOrUnknown("BKY"))
print(cityOrUnknown("ZZZ"))
