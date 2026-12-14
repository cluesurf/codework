# Generate browsable HTML reference docs from an Rd file via base tools:
#   R CMD Rdconv --type=html man/add_tax.Rd -o add_tax.html
add_tax <- function(price, rate) {
  round(price * (1 + rate), 2L)
}

rd_source <- paste(
  "\\name{add_tax}",
  "\\alias{add_tax}",
  "\\title{Add tax to a base price}",
  "\\usage{add_tax(price, rate)}",
  "\\arguments{",
  "  \\item{price}{Base price before tax.}",
  "  \\item{rate}{Fractional tax rate such as 0.08.}",
  "}",
  "\\value{Total price including tax rounded to two decimals.}",
  sep = "\n"
)

render_reference_html <- function(source_text) {
  input <- textConnection(source_text)
  on.exit(close(input), add = TRUE)
  capture.output(tools::Rd2HTML(tools::parse_Rd(input)))
}

html_lines <- render_reference_html(rd_source)
print(add_tax(100, 0.08))
print(any(grepl("add_tax", html_lines, fixed = TRUE)))
