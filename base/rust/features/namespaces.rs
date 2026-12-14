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
    let fields = ["a", "b"];
    assert_eq!(csv::format(&fields), "a,b");
    assert_eq!(tsv::format(&fields), "a\tb");
    println!("{} | {}", csv::format(&fields), tsv::format(&fields));
}
