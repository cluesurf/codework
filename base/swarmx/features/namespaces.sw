module formatting

namespace csv {
    pub def format(x: string) -> string {
        return x + ","
    }
}

namespace tsv {
    pub def format(x: string) -> string {
        return x + "\t"
    }
}

pub def main() -> (string, string) {
    return (csv::format("ada"), tsv::format("ada"))
}
