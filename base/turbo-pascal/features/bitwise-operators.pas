program BitwiseOperators;
const
  MaskA = $0C; { 0b1100 }
  MaskB = $0A; { 0b1010 }
begin
  WriteLn(MaskA and MaskB);        { 8 }
  WriteLn(MaskA or MaskB);         { 14 }
  WriteLn(MaskA xor MaskB);        { 6 }
  WriteLn((not MaskA) and $0F);    { 3 }
end.
