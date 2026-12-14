program ImageProcessing;

{$APPTYPE CONSOLE}
{$H+}

uses
  {$IFDEF UNIX}cthreads,{$ENDIF}
  SysUtils, Math, code;

var
  InputPath, OutputPath: string;
  OutW, OutH, Workers: SizeInt;
begin
  if ParamCount < 4 then
  begin
    WriteLn(ErrOutput, 'Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]');
    Halt(1);
  end;

  InputPath := ParamStr(1);
  OutputPath := ParamStr(2);
  OutW := StrToInt(ParamStr(3));
  OutH := StrToInt(ParamStr(4));
  Workers := 1;
  if ParamCount >= 5 then
    Workers := Max(1, StrToIntDef(ParamStr(5), 1));

  if (OutW <= 0) or (OutH <= 0) then
  begin
    WriteLn(ErrOutput, 'Invalid output dimensions');
    Halt(1);
  end;

  RunImageProcessing(InputPath, OutputPath, OutW, OutH, Workers);
end.
