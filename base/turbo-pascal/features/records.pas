program RecordsDemo;
type
  TBook = record
    Title: string[40];
    Pages: Integer;
  end;

function BookSummary(const b: TBook): string;
var
  pageText: string[12];
begin
  Str(b.Pages, pageText);
  BookSummary := b.Title + ' (' + pageText + ' pages)';
end;

const
  Guide: TBook = (Title: 'SICP'; Pages: 657);
begin
  WriteLn(BookSummary(Guide));
end.
