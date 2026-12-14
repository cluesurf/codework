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

output "summary" {
  value = "${var.book.title} (${var.book.pages} pages)"
}
