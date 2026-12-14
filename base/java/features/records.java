public class Records {
    record Book(String title, int pages) {}

    static String formatBook(Book book) {
        return book.title() + " (" + book.pages() + " pages)";
    }

    public static void main(String[] args) {
        Book book = new Book("SICP", 657);
        System.out.println(formatBook(book));
    }
}
