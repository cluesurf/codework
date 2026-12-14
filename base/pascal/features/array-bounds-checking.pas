{$mode objfpc}{$H+}{$R+}
program ArrayBoundsChecking;

uses
  SysUtils;

type
  TThreeIntegers = array[0..2] of Integer;

function ReadAt(const Numbers: TThreeIntegers; Index: Integer): Integer;
begin
  Result := Numbers[Index];
end;

var
  Numbers: TThreeIntegers = (10, 20, 30);
begin
  WriteLn(ReadAt(Numbers, 2));
  try
    WriteLn(ReadAt(Numbers, 5));
  except
    on Failure: ERangeError do
      WriteLn('bounds error: ', Failure.Message);
  end;
end.
