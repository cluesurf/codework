program InlineAssembly;

function AddAsm(a, b: LongInt): LongInt; assembler;
asm
  mov ax, word ptr a
  mov dx, word ptr a+2
  add ax, word ptr b
  adc dx, word ptr b+2
end;

begin
  WriteLn(AddAsm(19, 23)); { 42 }
end.
