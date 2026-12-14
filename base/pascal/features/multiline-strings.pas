{$mode objfpc}{$H+}
program MultilineStrings;

uses
  Classes;

const
  Address =
    'Line 1' + LineEnding +
    'Line 2';

var
  Lines: TStringList;
begin
  Lines := TStringList.Create;
  try
    Lines.Text := Address;
    WriteLn(Lines.Count);
  finally
    Lines.Free;
  end;
end.
