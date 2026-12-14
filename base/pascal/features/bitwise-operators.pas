{$mode objfpc}{$H+}
program BitwiseOperators;

const
  MaskA: Byte = %1100;
  MaskB: Byte = %1010;

begin
  WriteLn('AND: ', MaskA and MaskB);
  WriteLn('OR:  ', MaskA or MaskB);
  WriteLn('XOR: ', MaskA xor MaskB);
  WriteLn('NOT: ', (not MaskA) and %1111);
end.
