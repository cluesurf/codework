with Ada.Command_Line;
with Ada.Text_IO;
with Code;

procedure Test is
   Ok : Boolean := True;
begin
   if Ada.Command_Line.Argument_Count < 1 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Usage: program <input_file>");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Code (Ada.Command_Line.Argument (1), Ok);
   if not Ok then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Invalid matrix size");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
   end if;
end Test;
