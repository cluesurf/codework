// Compile to WebAssembly with Free Pascal's wasm32 target:
// fpc -Pwasm32 -Twasi -O2 webassembly-target.pas
{$mode objfpc}{$H+}
library WebAssemblyTarget;

function Add(A, B: Int32): Int32; cdecl;
begin
  Result := A + B;
end;

exports
  Add name 'add';

end.
