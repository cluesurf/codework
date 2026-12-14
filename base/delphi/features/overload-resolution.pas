program OverloadResolution;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function Describe(Value: Integer): string; overload;
begin
  Result := 'int: ' + IntToStr(Value);
end;

function Describe(const Value: string): string; overload;
begin
  Result := 'text: ' + Value;
end;

function Describe(First, Second: Integer): string; overload;
begin
  Result := 'pair: ' + IntToStr(First + Second);
end;

begin
  WriteLn(Describe(42));
  WriteLn(Describe('hi'));
  WriteLn(Describe(3, 4));
end.
