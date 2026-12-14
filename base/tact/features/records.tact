struct Book {
    title: String;
    pages: Int as uint32;
}

fun formatBook(): String {
    let book: Book = Book{ title: "SICP", pages: 657 };
    let sb: StringBuilder = beginString();
    sb.append(book.title);
    sb.append(" (");
    sb.append(book.pages.toString());
    sb.append(" pages)");
    return sb.toString();
}
