-- Link a fully static standalone executable with zero shared library imports:
--   gprbuild -P hello.gpr -bargs -static -largs -static
--   ldd ./hello
with Ada.Text_IO;

procedure Single_Static_Binary_Distribution with SPARK_Mode => On is
begin
   Ada.Text_IO.Put_Line ("Hello, Ada!");
end Single_Static_Binary_Distribution;
