typedef Book = {
    final title:String;
    final pages:Int;
};

class Main {
    static function formatBook(book:Book):String {
        return '${book.title} (${book.pages} pages)';
    }

    static function main() {
        final book:Book = {title: "SICP", pages: 657};
        trace(formatBook(book));
    }
}
