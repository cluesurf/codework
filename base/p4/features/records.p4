#include <core.p4>

struct Book {
    bit<32> title_code; // ASCII "SICP" = 0x53494350
    bit<16> pages;
}

bit<16> bookPages(in Book book) {
    return book.pages;
}

control RecordsDemo(out Book sicp, out bit<16> pages) {
    apply {
        sicp  = { title_code = 32w0x53494350, pages = 16w657 };
        pages = bookPages(sicp); // 657
    }
}
