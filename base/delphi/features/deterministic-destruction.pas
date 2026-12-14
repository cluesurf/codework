program DeterministicDestruction;

{$APPTYPE CONSOLE}

uses
  System.Classes;

type
  TScopeGuard = record
    Name: string;
    Log: TStringList;
    class operator Initialize(out Dest: TScopeGuard);
    class operator Finalize(var Dest: TScopeGuard);
  end;

class operator TScopeGuard.Initialize(out Dest: TScopeGuard);
begin
  Dest.Name := '';
  Dest.Log := nil;
end;

class operator TScopeGuard.Finalize(var Dest: TScopeGuard);
begin
  if (Dest.Log <> nil) and (Dest.Name <> '') then
    Dest.Log.Add('drop:' + Dest.Name);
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
