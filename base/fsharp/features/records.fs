type Book = { Title: string; Pages: int }

let formatSummary book =
    $"{book.Title} ({book.Pages} pages)"

let book = { Title = "SICP"; Pages = 657 }
printfn "%s" (formatSummary book)
