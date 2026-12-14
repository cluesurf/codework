module lookup

pub def findCity(code: string) -> string? {
    if code == "BKY" { return "Berkeley" }
    return none
}

test "optional values require fallback" {
    let known = findCity("BKY") ?? "unknown"
    let missing = findCity("ZZZ") ?? "unknown"
    assert known == "Berkeley"
    assert missing == "unknown"
}
