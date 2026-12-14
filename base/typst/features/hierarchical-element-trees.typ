#let source = "<catalog version=\"1\"><book id=\"b1\"><title>Signals</title></book></catalog>"
#let tree = xml(bytes(source))

#let catalog = tree.first()
#let book = catalog.children.first()
#let title-node = book.children.first()

#let summary = (
  id: book.attrs.id,
  title: title-node.children.first(),
)

#assert.eq(summary, (id: "b1", title: "Signals"))
