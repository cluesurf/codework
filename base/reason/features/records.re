type book = {
  title: string,
  pages: int,
};

let summarize = book => Printf.sprintf("%s (%d pages)", book.title, book.pages);

let () = {
  let sicp = {title: "SICP", pages: 657};
  let summary = summarize(sicp);
  assert(summary == "SICP (657 pages)");
  print_endline(summary);
};
