let
  book = {
    title = "SICP";
    pages = 657;
  };
  summarize = entry: "${entry.title} (${toString entry.pages} pages)";
in
assert summarize book == "SICP (657 pages)";
{
  inherit book;
  summary = summarize book;
}
