module reader_cap

// Only the passed read-only FileReader capability grants access to /tmp/data.txt.
// No ambient filesystem or socket authority exists inside count_lines.
pub def count_lines(reader: FileReader) -> int {
    let content = reader.read_all()
    return content.lines().length
}

pub def main(fs: FsCap) -> int uses [io] {
    let reader = fs.open_readonly("/tmp/data.txt")
    return count_lines(reader)
}
