{$mode objfpc}{$H+}
{$modeswitch advancedrecords}
program DeterministicDestruction;

uses
  Classes;

type
  TScopeGuard = record
    Name: string;
    Log: TStringList;
    class operator Initialize(var Instance: TScopeGuard);
    class operator Finalize(var Instance: TScopeGuard);
  end;

class operator TScopeGuard.Initialize(var Instance: TScopeGuard);
begin
  Instance.Log := nil;
end;

class operator TScopeGuard.Finalize(var Instance: TScopeGuard);
begin
  if (Instance.Log <> nil) and (Instance.Name <> '') then
    Instance.Log.Add('drop:' + Instance.Name);
end;

procedure RunNested(Log: TStringList);
var
  OuterGuard: TScopeGuard;

  procedure EnterInner;
  var
    InnerGuard: TScopeGuard;
  begin
    InnerGuard.Name := 'inner';
    InnerGuard.Log := Log;
  end;

begin
  OuterGuard.Name := 'outer';
  OuterGuard.Log := Log;
  EnterInner;
end;

var
  Log: TStringList;
begin
  Log := TStringList.Create;
  try
    RunNested(Log);
    WriteLn(Log.CommaText);
  finally
    Log.Free;
  end;
end.
