program MultilineStrings;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

const
  Address = '''
    Line 1
    Line 2
    ''';

var
  Lines: TArray<string>;
begin
  Lines := Address.Split([sLineBreak]);
  WriteLn(Length(Lines));
  WriteLn(Address);
end.
