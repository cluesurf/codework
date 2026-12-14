let Book = {
  title | String,
  pages | Number,
}
in
let book | Book = {
  title = "SICP",
  pages = 657,
}
in
{
  summary = "%{book.title} (%{std.to_string book.pages} pages)",
}
