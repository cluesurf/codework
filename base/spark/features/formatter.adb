-- Official Ada/SPARK code formatter: `gnatpp -P project.gpr formatter.adb`
with Ada.Text_IO;

procedure Formatter with SPARK_Mode => On is
   function Greet (Name : String) return String is
      ("Hello, " & Name & "!");
begin
   Ada.Text_IO.Put_Line (Greet ("Ada"));
end Formatter;
