{$mode objfpc}{$H+}
program ConcurrentTasks;

uses
  {$IFDEF UNIX}cthreads,{$ENDIF}
  SysUtils, Math, code;

var
  BaseUrl, JobsPath: AnsiString;
  Concurrency: SizeInt;
begin
  if ParamCount < 3 then
  begin
    WriteLn(StdErr, 'Usage: program <base_url> <jobs_file> <concurrency>');
    Halt(1);
  end;

  BaseUrl := ParamStr(1);
  JobsPath := ParamStr(2);
  Concurrency := Max(1, StrToIntDef(ParamStr(3), 1));

  RunConcurrentTasks(BaseUrl, JobsPath, Concurrency);
end.
