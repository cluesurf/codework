{$mode objfpc}{$H+}
program ExpressionEvaluator;

uses
  SysUtils, code;

begin
  if ParamCount < 1 then
  begin
    WriteLn(StdErr, 'Usage: program <input_file>');
    Halt(1);
  end;

  RunExpressionEvaluator(ParamStr(1));
end.
