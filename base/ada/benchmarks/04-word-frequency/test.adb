with Ada.Command_Line;
with Ada.Text_IO;
with Code;

procedure Test is
   Top_N : Integer := 10;
begin
   if Ada.Command_Line.Argument_Count < 1 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Usage: program <input_file> [top_n]");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   if Ada.Command_Line.Argument_Count >= 2 then
      declare
         Parsed : constant Integer := Integer'Value (Ada.Command_Line.Argument (2));
      begin
         Top_N := (if Parsed > 0 then Parsed else 0);
      end;
   end if;

   Code (Ada.Command_Line.Argument (1), Top_N);
end Test;
