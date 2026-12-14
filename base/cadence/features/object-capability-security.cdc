access(all) resource interface FileReader {
    access(all) view fun readLines(): [String]
}

access(all) resource DataFile: FileReader {
    access(self) let lines: [String]
    init(_ lines: [String]) { self.lines = lines }
    access(all) view fun readLines(): [String] { return self.lines }
}

// Untrusted callers receive only the narrow `&{FileReader}` capability with no ambient FS.
access(all) view fun countLines(_ reader: &{FileReader}): Int {
    return reader.readLines().length
}

access(all) fun main(): Int {
    let file <- create DataFile(["alpha", "beta", "gamma"])
    let count = countLines(&file as &{FileReader})
    destroy file
    return count
}
