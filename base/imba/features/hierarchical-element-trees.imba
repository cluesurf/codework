const doc = <catalog version="1">
	<book id="b1">
		<title> "Signals"

const book = doc.querySelector("book")
const bookId = book.getAttribute("id")
const titleText = book.querySelector("title").textContent
console.log(bookId, titleText)
