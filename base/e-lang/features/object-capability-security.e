def makeReadOnlyFile(file) {
    return def fileReader {
        to readText() :String { return file.getText() }
    }
}

def count_lines(reader) :int {
    return reader.readText().split("\n").size()
}

# Caller grants only a read-only facet for /tmp/data.txt; no ambient FS or network exists.
def reader := makeReadOnlyFile(<file:/tmp/data.txt>)
println(count_lines(reader))
