with Ada.Text_IO;

procedure Variable_Assignment is
   function Run_Score return Integer is
      Score : Integer := 10;
   begin
      Score := Score + 15;
      Score := 40;
      return Score;
   end Run_Score;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Run_Score));
end Variable_Assignment;
