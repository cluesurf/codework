{$mode objfpc}{$H+}{$writeableconst off}
program RecordsDemo;

uses
  SysUtils;

type
  TBook = record
    Title: string;
    Pages: Integer;
  end;

function FormatBook(const Book: TBook): string;
begin
  Result := Format('%s (%d pages)', [Book.Title, Book.Pages]);
end;

const
  Book: TBook = (Title: 'SICP'; Pages: 657);

begin
  WriteLn(FormatBook(Book));
end.
