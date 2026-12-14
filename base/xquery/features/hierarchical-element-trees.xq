xquery version "3.1";

let $catalog :=
  <catalog version="1">
    <book id="b1">
      <title>Signals</title>
    </book>
  </catalog>
let $book := $catalog/book[1]
return map {
  "id": string($book/@id),
  "title": string($book/title)
}
