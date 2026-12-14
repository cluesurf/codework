mod csv {
    pub fn format(x: &str) -> String {
        format!("{},", x)
    }
}

mod tsv {
    pub fn format(x: &str) -> String {
        format!("{}\t", x)
    }
}

fn main() {
    assert_eq!(csv::format("ada"), "ada,");
    assert_eq!(tsv::format("ada"), "ada\t");
}
