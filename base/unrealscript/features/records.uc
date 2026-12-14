class LibraryRecord extends Object;

struct Book {
    var string Title;
    var int Pages;
};

function string FormatBook() {
    local Book Entry;
    Entry.Title = "SICP";
    Entry.Pages = 657;
    return Entry.Title $ " (" $ Entry.Pages $ " pages)";
}
