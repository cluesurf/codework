namespace RecordsDemo;

type
  Book = public record
  public
    readonly Title: String;
    readonly Pages: Integer;
    constructor(aTitle: String; aPages: Integer);
    begin
      Title := aTitle;
      Pages := aPages;
    end;
  end;

method Run: String;
begin
  var book := new Book('SICP', 657);
  exit $"{book.Title} ({book.Pages} pages)";
end;

end.
