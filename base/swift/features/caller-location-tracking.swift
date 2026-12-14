func assertPositive(
    _ n: Int,
    file: String = #fileID,
    line: Int = #line
) -> String {
    precondition(n > 0, "Non-positive value at \(file):\(line)")
    return "\(file):\(line)"
}

let location = assertPositive(5)
print(location)
