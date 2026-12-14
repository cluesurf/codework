-- GPRbuild manifest (greet_cli.gpr):
--   project Greet_Cli is
--      for Source_Dirs use (".");
--      for Main use ("integrated-build-system.adb");
--      for Executable ("integrated-build-system.adb") use "greet-cli";
--   end Greet_Cli;
-- Build and verify: `gprbuild -P greet_cli.gpr` and `gnatprove -P greet_cli.gpr`
with Ada.Text_IO;

procedure Greet_Cli with SPARK_Mode => On is
begin
   Ada.Text_IO.Put_Line ("Hello, Ada!");
end Greet_Cli;
