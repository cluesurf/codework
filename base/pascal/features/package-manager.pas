// Build with Free Pascal's package manager (fppkg / fpmake):
// fpc fpmake.pp && ./fpmake build
{$mode objfpc}{$H+}
program fpmake;

uses
  fpmkunit;

var
  BuildPackage: TPackage;
begin
  with Installer do
  begin
    BuildPackage := AddPackage('hello-demo');
    BuildPackage.Version := '1.0.0';
    BuildPackage.Targets.AddProgram('hello.pas');
    Run;
  end;
end.
