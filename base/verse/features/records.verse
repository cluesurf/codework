book := struct:
    Title : string = ""
    Pages : int = 0

Summarize(Item : book) : string =
    "{Item.Title} ({Item.Pages} pages)"

RunBookSummary() : string =
    Item := book{Title := "SICP", Pages := 657}
    Summarize(Item)
