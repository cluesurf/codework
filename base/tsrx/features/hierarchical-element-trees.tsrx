export interface BookSummary {
  id: string
  title: string
}

export function CatalogDocument() @{
  <>
    <catalog version="1">
      <book id="b1">
        <title>Signals</title>
      </book>
    </catalog>
  </>
}

export function queryBook(): BookSummary {
  const tree = { version: '1', book: { id: 'b1', title: 'Signals' } }
  return { id: tree.book.id, title: tree.book.title }
}

console.log(queryBook())
