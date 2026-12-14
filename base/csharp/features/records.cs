using System;

var book = new Book("SICP", 657);
Console.WriteLine($"{book.Title} ({book.Pages} pages)");

sealed record Book(string Title, int Pages);
