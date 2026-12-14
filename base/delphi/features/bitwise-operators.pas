program BitwiseOperators;

{$APPTYPE CONSOLE}

const
  MaskA: Byte = %1100;
  MaskB: Byte = %1010;

begin
  WriteLn('and=', MaskA and MaskB);
  WriteLn('or=', MaskA or MaskB);
  WriteLn('xor=', MaskA xor MaskB);
  WriteLn('not4=', (not MaskA) and %1111);
end.
