mod csv {
    pub fn format(fields: &[&str]) -> String {
        fields.join(",")
    }
}

mod tsv {
    pub fn format(fields: &[&str]) -> String {
        fields.join("\t")
    }
}

fn main() {
    assert_eq!(csv::format(&["a", "b"]), "a,b");
    assert_eq!(tsv::format(&["a", "b"]), "a\tb");
}
