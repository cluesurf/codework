variable "book" {
  type = object({
    title = string
    pages = number
  })
  default = {
    title = "SICP"
    pages = 657
  }
}

output "book_summary" {
  value = "${var.book.title} (${var.book.pages} pages)"
}
