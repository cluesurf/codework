-- Compile ahead of time to a standalone native binary:
--   gprbuild -P hello.gpr -cargs -O2
--   ./hello
with Ada.Text_IO;

procedure Native_Compilation with SPARK_Mode => On is
begin
   Ada.Text_IO.Put_Line ("Hello, Ada!");
end Native_Compilation;
