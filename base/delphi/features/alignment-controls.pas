program AlignmentControls;

{$APPTYPE CONSOLE}
{$ALIGN 16}

type
  PCacheLineCounter = ^TCacheLineCounter;
  TCacheLineCounter = record
    Count: Int64;
    Padding: array[0..55] of Byte;
  end;

var
  RawBlock: Pointer;
  Counter: PCacheLineCounter;
begin
  GetMem(RawBlock, SizeOf(TCacheLineCounter) + 63);
  try
    Counter := PCacheLineCounter((NativeUInt(RawBlock) + 63) and (not NativeUInt(63)));
    Counter^.Count := 42;
    WriteLn('size=', SizeOf(TCacheLineCounter));
    WriteLn('address mod 64=', NativeUInt(Counter) mod 64);
  finally
    FreeMem(RawBlock);
  end;
end.
