{$mode objfpc}{$H+}
program WordFrequency;

uses
  SysUtils, Math, code;

var
  InputPath: AnsiString;
  TopN: SizeInt;
begin
  if ParamCount < 1 then
  begin
    WriteLn(StdErr, 'Usage: program <input_file> [top_n]');
    Halt(1);
  end;

  InputPath := ParamStr(1);
  TopN := 10;
  if ParamCount >= 2 then
    TopN := Max(0, StrToIntDef(ParamStr(2), 10));

  RunWordFrequency(InputPath, TopN);
end.
