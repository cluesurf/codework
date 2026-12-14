{$mode objfpc}{$H+}
program AlignmentControls;

{$push}
{$codealign recordmin=64}
{$codealign varmin=64}
type
  TCacheLineCounter = record
    Count: Int64;
  end;

var
  Counter: TCacheLineCounter;
{$pop}

begin
  Counter.Count := 42;
  WriteLn('size=', SizeOf(TCacheLineCounter));
  WriteLn('address mod 64=', PtrUInt(@Counter) mod 64);
end.
