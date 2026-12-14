-- Configure main unit in GPR project: for Main use ("designated-entry-point.adb");
with Ada.Command_Line;
with Ada.Text_IO;

procedure Main with SPARK_Mode => On is
begin
   Ada.Text_IO.Put_Line ("ready");
   Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Success);
end Main;
