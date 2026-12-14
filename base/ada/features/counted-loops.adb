with Ada.Text_IO;

procedure Counted_Loops is
   function Sum_Squares (Low, High : Integer) return Integer is
      Total : Integer := 0;
   begin
      for I in Low .. High loop
         Total := Total + I * I;
      end loop;
      return Total;
   end Sum_Squares;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Sum_Squares (1, 5)));
   Ada.Text_IO.Put_Line (Integer'Image (Sum_Squares (1, 3)));
end Counted_Loops;
