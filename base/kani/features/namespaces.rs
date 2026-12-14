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

#[kani::proof]
fn verify_namespaces() {
    let row = ["a", "b"];
    assert_eq!(csv::format(&row), "a,b");
    assert_eq!(tsv::format(&row), "a\tb");
}
