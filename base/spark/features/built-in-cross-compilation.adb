-- Cross-compile with GPRbuild target selection:
--   gprbuild --target=x86_64-linux-gnu -P hello.gpr
--   gprbuild --target=aarch64-apple-darwin -P hello.gpr
with Ada.Text_IO;

procedure Built_In_Cross_Compilation with SPARK_Mode => On is
begin
   Ada.Text_IO.Put_Line ("Hello, Ada!");
end Built_In_Cross_Compilation;
