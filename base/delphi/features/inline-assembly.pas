program InlineAssembly;

{$APPTYPE CONSOLE}

{$IFDEF CPUX64}
function AddAsm(A, B: UInt64): UInt64;
asm
  MOV RAX, A
  ADD RAX, B
end;
{$ELSE}
function AddAsm(A, B: UInt64): UInt64;
begin
  Result := A + B;
end;
{$ENDIF}

begin
  WriteLn(AddAsm(19, 23));
end.
