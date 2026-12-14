{$mode objfpc}{$H+}
program MatrixMultiplication;

uses
  SysUtils, code;

begin
  if ParamCount < 1 then
  begin
    WriteLn(StdErr, 'Usage: program <input_file>');
    Halt(1);
  end;

  if not RunMatrixMultiplication(ParamStr(1)) then
  begin
    WriteLn(StdErr, 'Missing matrix dimension');
    Halt(1);
  end;
end.
