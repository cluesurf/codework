with Ada.Command_Line;
with Ada.Text_IO;
with Code;

procedure Test is
   Out_W    : Natural;
   Out_H    : Natural;
   Workers  : Natural := 1;
   Err_Code : Natural := 0;
begin
   if Ada.Command_Line.Argument_Count < 4 then
      Ada.Text_IO.Put_Line
        (Ada.Text_IO.Standard_Error,
         "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Out_W := Natural'Value (Ada.Command_Line.Argument (3));
   Out_H := Natural'Value (Ada.Command_Line.Argument (4));
   if Ada.Command_Line.Argument_Count >= 5 then
      declare
         W : constant Integer := Integer'Value (Ada.Command_Line.Argument (5));
      begin
         Workers := (if W > 1 then Natural (W) else 1);
      end;
   end if;
   if Out_W = 0 or else Out_H = 0 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Invalid output dimensions");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Code
     (Ada.Command_Line.Argument (1),
      Ada.Command_Line.Argument (2),
      Out_W,
      Out_H,
      Workers,
      Err_Code);

   if Err_Code = 1 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Invalid P6 PPM header");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
   elsif Err_Code = 2 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Truncated P6 pixel payload");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
   end if;
end Test;
