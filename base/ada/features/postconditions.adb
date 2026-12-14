pragma Assertion_Policy (Check);

with Ada.Text_IO;

procedure Postconditions is
   function Abs_Val (X : Integer) return Integer
     with Post =>
       Abs_Val'Result >= 0
       and then (Abs_Val'Result = X or else Abs_Val'Result = -X);

   function Abs_Val (X : Integer) return Integer is
   begin
      if X < 0 then
         return -X;
      end if;
      return X;
   end Abs_Val;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Abs_Val (-7)));
   Ada.Text_IO.Put_Line (Integer'Image (Abs_Val (4)));
end Postconditions;
