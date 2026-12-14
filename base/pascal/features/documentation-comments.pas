{$mode objfpc}{$H+}
unit DocumentationComments;

interface

{ Doubles an integer value.
  @param(Number The input integer to multiply by two.)
  @returns(Twice the value of Number.) }
function Double(Number: Integer): Integer;

implementation

function Double(Number: Integer): Integer;
begin
  Result := Number * 2;
end;

end.
