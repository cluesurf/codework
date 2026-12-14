with Ada.Text_IO;

procedure Hello
   with SPARK_Mode => On
is
begin
   Ada.Text_IO.Put_Line("Hello, World!");
end Hello;
