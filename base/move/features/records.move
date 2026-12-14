module demo::records {
    use std::vector;

    public struct Book has copy, drop {
        title: vector<u8>,
        pages: u64,
    }

    fun u64_to_bytes(mut n: u64): vector<u8> {
        if (n == 0) {
            return b"0"
        };
        let mut digits = vector::empty<u8>();
        while (n > 0) {
            vector::push_back(&mut digits, ((48 + (n % 10)) as u8));
            n = n / 10;
        };
        vector::reverse(&mut digits);
        digits
    }

    public fun summary(book: &Book): vector<u8> {
        let mut out = book.title;
        vector::append(&mut out, b" (");
        vector::append(&mut out, u64_to_bytes(book.pages));
        vector::append(&mut out, b" pages)");
        out
    }

    #[test]
    fun test_records() {
        let book = Book { title: b"SICP", pages: 657 };
        assert!(summary(&book) == b"SICP (657 pages)", 0);
    }
}
