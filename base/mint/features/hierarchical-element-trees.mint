component CatalogView {
  fun bookId : String {
    "b1"
  }

  fun bookTitle : String {
    "Signals"
  }

  fun render : Html {
    <catalog version="1">
      <book id={bookId()}>
        <title>bookTitle()</title>
      </book>
    </catalog>
  }
}
