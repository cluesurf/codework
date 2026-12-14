with Ada.Command_Line;
with Ada.Text_IO;
with Code;

procedure Test is
begin
   if Ada.Command_Line.Argument_Count < 1 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Usage: program <input_file>");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Code (Ada.Command_Line.Argument (1));
end Test;
