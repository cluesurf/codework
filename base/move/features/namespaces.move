module demo::csv {
    use std::vector;

    public fun format(items: &vector<vector<u8>>): vector<u8> {
        let mut out = items[0];
        vector::append(&mut out, b",");
        vector::append(&mut out, items[1]);
        out
    }
}

module demo::tsv {
    use std::vector;

    public fun format(items: &vector<vector<u8>>): vector<u8> {
        let mut out = items[0];
        vector::append(&mut out, b"\t");
        vector::append(&mut out, items[1]);
        out
    }
}

module demo::namespace_main {
    use demo::csv;
    use demo::tsv;

    #[test]
    fun test_namespaces() {
        let row = vector[b"a", b"b"];
        assert!(csv::format(&row) == b"a,b", 0);
        assert!(tsv::format(&row) == b"a\tb", 1);
    }
}
