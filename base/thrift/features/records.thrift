// Record struct with named fields and compile-time constant instance
struct Book {
  1: required string title,
  2: required i32 pages,
}

const Book SICP = {
  "title": "SICP",
  "pages": 657,
}

service CatalogService {
  string formatSummary(1: required Book book),
}
