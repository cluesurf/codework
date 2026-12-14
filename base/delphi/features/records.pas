program RecordsDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBook = record
  strict private
    FTitle: string;
    FPages: Integer;
  public
    constructor Create(const ATitle: string; APages: Integer);
    function Summary: string;
    property Title: string read FTitle;
    property Pages: Integer read FPages;
  end;

constructor TBook.Create(const ATitle: string; APages: Integer);
begin
  FTitle := ATitle;
  FPages := APages;
end;

function TBook.Summary: string;
begin
  Result := Format('%s (%d pages)', [FTitle, FPages]);
end;

var
  Book: TBook;
begin
  Book := TBook.Create('SICP', 657);
  WriteLn(Book.Summary);
end.
