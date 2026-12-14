use vstd::prelude::*;

pub mod csv {
    use vstd::prelude::*;

    verus! {

    pub open spec fn delimiter() -> char { ',' }

    } // verus!

    pub fn format(items: &[&str]) -> String {
        items.join(",")
    }
}

pub mod tsv {
    use vstd::prelude::*;

    verus! {

    pub open spec fn delimiter() -> char { '\t' }

    } // verus!

    pub fn format(items: &[&str]) -> String {
        items.join("\t")
    }
}

fn main() {
    assert_eq!(csv::format(&["a", "b"]), "a,b");
    assert_eq!(tsv::format(&["a", "b"]), "a\tb");
}
