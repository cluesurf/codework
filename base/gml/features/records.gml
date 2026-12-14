function Book(_title, _pages) constructor {
    title = _title;
    pages = _pages;
    static summary = function() {
        return title + " (" + string(pages) + " pages)";
    };
}

var sicp = new Book("SICP", 657);
var text = sicp.summary();
