mod csv {
    pub fn format(x: str) -> str { return x + ","; }
}

mod tsv {
    pub fn format(x: str) -> str { return x + "\t"; }
}

fn main() {
    let a = csv::format("ada");
    let b = tsv::format("ada");
}
