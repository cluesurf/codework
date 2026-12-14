program FinallyBlocks;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.Classes;

procedure RunWithCleanup(ShouldFail: Boolean; Log: TStringList);
begin
  Log.Add('open');
  try
    if ShouldFail then
      raise Exception.Create('operation failed');
  finally
    Log.Add('closed');
  end;
end;

var
  Log: TStringList;
begin
  Log := TStringList.Create;
  try
    RunWithCleanup(False, Log);
    WriteLn('normal: ', Log.CommaText);
    Log.Clear;
    try
      RunWithCleanup(True, Log);
    except
      on E: Exception do
        WriteLn('failed: ', Log.CommaText);
    end;
  finally
    Log.Free;
  end;
end.
