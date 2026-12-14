program BinaryTrees;

{$APPTYPE CONSOLE}
{$H+}

uses
  SysUtils, code;

var
  MaxDepth: Integer;
begin
  MaxDepth := 14;
  if ParamCount >= 1 then
    MaxDepth := StrToIntDef(ParamStr(1), 14);

  RunBinaryTrees(MaxDepth);
end.
