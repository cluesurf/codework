export const catalogTree = (
  <catalog version="1">
    <book id="b1">
      <title>Signals</title>
    </book>
  </catalog>
)

export function queryBook(tree = catalogTree) {
  const book = tree.props.children
  const titleNode = book.props.children
  return {
    id: book.props.id,
    title: titleNode.props.children,
  }
}
