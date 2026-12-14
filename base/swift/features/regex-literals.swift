func matches(_ text: String) -> Bool {
    let semver = #/^\d+\.\d+\.\d+$/#
    return text.wholeMatch(of: semver) != nil
}

print(matches("1.4.2"))
print(matches("v1.4"))
