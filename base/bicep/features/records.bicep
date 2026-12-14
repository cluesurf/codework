type Book = {
  title: string
  pages: int
}

var sicp Book = {
  title: 'SICP'
  pages: 657
}

output summary string = '${sicp.title} (${sicp.pages} pages)'
