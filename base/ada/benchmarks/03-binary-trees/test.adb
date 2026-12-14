with Ada.Command_Line;
with Code;

procedure Test is
   Requested : Integer := 14;
begin
   if Ada.Command_Line.Argument_Count >= 1 then
      Requested := Integer'Value (Ada.Command_Line.Argument (1));
   end if;

   Code (Requested);
end Test;
