program ArrayBoundsChecking;

{$APPTYPE CONSOLE}
{$RANGECHECKS ON}

uses
  System.SysUtils;

type
  TThreeInts = array[0..2] of Integer;

function ReadAt(const Numbers: TThreeInts; Index: Integer): Integer;
begin
  Result := Numbers[Index];
end;

const
  Numbers: TThreeInts = (10, 20, 30);

begin
  WriteLn(ReadAt(Numbers, 2));
  try
    WriteLn(ReadAt(Numbers, 5));
  except
    on E: ERangeError do
      WriteLn('bounds error: ', E.Message);
  end;
end.
