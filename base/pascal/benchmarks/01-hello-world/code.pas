{$mode objfpc}{$H+}
unit code;

interface

function HelloMessage: AnsiString;

implementation

function HelloMessage: AnsiString;
begin
  Result := 'Hello, world!';
end;

end.
