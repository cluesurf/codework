{$mode objfpc}{$H+}
program ImageProcessing;

uses
  {$IFDEF UNIX}cthreads,{$ENDIF}
  SysUtils, Math, code;

var
  InputPpm, OutputPgm: AnsiString;
  OutW, OutH, Workers: SizeInt;
begin
  if ParamCount < 4 then
  begin
    WriteLn(StdErr, 'Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]');
    Halt(1);
  end;

  InputPpm := ParamStr(1);
  OutputPgm := ParamStr(2);
  OutW := StrToInt(ParamStr(3));
  OutH := StrToInt(ParamStr(4));
  Workers := 1;
  if ParamCount >= 5 then
    Workers := Max(1, StrToIntDef(ParamStr(5), 1));

  RunImageProcessing(InputPpm, OutputPgm, OutW, OutH, Workers);
end.
