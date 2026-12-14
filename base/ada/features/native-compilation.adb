-- Compile to a standalone native binary:
-- gnatmake -O2 native_compilation.adb -o hello
with Ada.Text_IO;

procedure Native_Compilation is
begin
   Ada.Text_IO.Put_Line ("Hello, Ada!");
end Native_Compilation;
