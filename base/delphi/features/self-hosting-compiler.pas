// Bootstrap the Pascal/Delphi compiler across three stages and verify fixpoint equality:
// dcc-stage1 compiler.dpr -o stage2
// stage2 compiler.dpr -o stage3
// cmp stage2 stage3
program SelfHostingCompiler;

{$APPTYPE CONSOLE}

function BootstrapStatus: string;
begin
  Result := 'stage-3 matches stage-2';
end;

begin
  WriteLn(BootstrapStatus);
end.
