with Ada.Text_IO;

procedure Non_Empty_And_Bounded_Numeric_Types is
   subtype Percentage is Integer range 0 .. 100;

   function Scale_Score (Score : Percentage) return Percentage is
   begin
      return Score;
   end Scale_Score;

   Invalid_Input : Integer := 120;
begin
   Ada.Text_IO.Put_Line (Percentage'Image (Scale_Score (75)));
   begin
      Ada.Text_IO.Put_Line (Percentage'Image (Scale_Score (Invalid_Input)));
   exception
      when Constraint_Error =>
         Ada.Text_IO.Put_Line ("range constraint error");
   end;
end Non_Empty_And_Bounded_Numeric_Types;
