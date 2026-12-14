program IndentStripping;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

const
  Poem = '''
    first
      second
    ''';

var
  Lines: TArray<string>;
begin
  Lines := Poem.Split([sLineBreak]);
  WriteLn(Poem.StartsWith('first'));
  WriteLn(Lines[0]);
  WriteLn(Lines[1]);
end.
