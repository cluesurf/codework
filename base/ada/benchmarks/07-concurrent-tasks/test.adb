with Ada.Command_Line;
with Ada.Text_IO;
with Code;

procedure Test is
   Concurrency : Natural := 4;
begin
   if Ada.Command_Line.Argument_Count < 3 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Usage: program <base_url> <jobs_file> <concurrency>");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   declare
      Parsed : constant Integer := Integer'Value (Ada.Command_Line.Argument (3));
   begin
      Concurrency := (if Parsed > 1 then Natural (Parsed) else 1);
   end;

   Code (Ada.Command_Line.Argument (1), Ada.Command_Line.Argument (2), Concurrency);
end Test;
