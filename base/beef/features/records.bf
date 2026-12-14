using System;

namespace Demo;

struct Book
{
    public readonly StringView Title;
    public readonly int Pages;

    public this(StringView title, int pages)
    {
        Title = title;
        Pages = pages;
    }

    public void Summary(String outText)
    {
        outText.AppendF("{} ({} pages)", Title, Pages);
    }
}

class Program
{
    public static void Main()
    {
        let book = Book("SICP", 657);
        let summary = scope String();
        book.Summary(summary);
        Console.WriteLine(summary); // SICP (657 pages)
    }
}
