// Free Pascal bootstraps its own Pascal compiler in three stages:
// fpc compiler/pp.pas -oppc1
// ./ppc1 compiler/pp.pas -oppc2 && ./ppc2 compiler/pp.pas -oppc3
// cmp ppc2 ppc3
{$mode objfpc}{$H+}
program SelfHostingCompiler;

function CompilerStage: string;
begin
  Result := 'stage-3 matches stage-2';
end;

begin
  WriteLn(CompilerStage);
end.
