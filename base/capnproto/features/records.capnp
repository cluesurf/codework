@0x863dd4f510f7b200;

struct Book {
  title @0 :Text;
  pages @1 :UInt32;
}

interface BookFormatter {
  summarize @0 (book :Book) -> (summary :Text);
}

const sicp :Book = (title = "SICP", pages = 657);
const expectedSummary :Text = "SICP (657 pages)";
