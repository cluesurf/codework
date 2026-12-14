// Immutable record-like dictionary and readonly attributes for Book
dictionary BookInit {
  required DOMString title;
  required unsigned long pages;
};

[Exposed=(Window, Worker)]
interface Book {
  constructor(BookInit init);
  readonly attribute DOMString title;
  readonly attribute unsigned long pages;
  DOMString summary();
};
