{$mode objfpc}{$H+}
{$IFDEF CPUX86_64}{$asmmode intel}{$ENDIF}
program InlineAssembly;

{$IFDEF CPUX86_64}
function AddAsm(A, B: UInt64): UInt64;
begin
  asm
    mov rax, A
    add rax, B
    mov Result, rax
  end ['rax'];
end;
{$ELSE}
  {$IFDEF CPUAARCH64}
  function AddAsm(A, B: UInt64): UInt64; assembler; nostackframe;
  asm
    add x0, x0, x1
  end;
  {$ELSE}
  function AddAsm(A, B: UInt64): UInt64;
  begin
    Result := A + B;
  end;
  {$ENDIF}
{$ENDIF}

begin
  WriteLn(AddAsm(19, 23));
end.
