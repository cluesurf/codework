// Build executable target greet-cli with Free Pascal's integrated fpmake system:
// fpc fpmake.pp && ./fpmake compile
{$mode objfpc}{$H+}
program IntegratedBuildSystem;

uses
  fpmkunit;

var
  BuildPackage: TPackage;
begin
  with Installer do
  begin
    BuildPackage := AddPackage('greet-cli');
    BuildPackage.Version := '1.0.0';
    BuildPackage.Targets.AddProgram('greet_cli.pas');
    Run;
  end;
end.
