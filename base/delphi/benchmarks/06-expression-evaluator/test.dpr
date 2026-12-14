program ExpressionEvaluator;

{$APPTYPE CONSOLE}
{$H+}

uses
  SysUtils, code;

begin
  if ParamCount < 1 then
  begin
    WriteLn(ErrOutput, 'Usage: main <input_file>');
    Halt(1);
  end;

  RunExpressionEvaluator(ParamStr(1));
end.
