{$mode objfpc}{$H+}
program ConditionalStatements;

uses
  Classes;

procedure RecordSign(Value: Integer; Log: TStringList);
begin
  if Value > 0 then
    Log.Add('pos')
  else if Value = 0 then
    Log.Add('zero')
  else
    Log.Add('neg');
end;

var
  Log: TStringList;
begin
  Log := TStringList.Create;
  try
    RecordSign(4, Log);
    RecordSign(0, Log);
    RecordSign(-9, Log);
    WriteLn(Log.CommaText);
  finally
    Log.Free;
  end;
end.
