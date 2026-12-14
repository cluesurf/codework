with Ada.Text_IO;

procedure Static_Typing is
   function Line_Total (Unit_Price : Integer; Quantity : Integer) return Integer is
   begin
      return Unit_Price * Quantity;
   end Line_Total;
begin
   -- Line_Total ("15", 3) is rejected at compile time.
   Ada.Text_IO.Put_Line (Integer'Image (Line_Total (15, 3)));
end Static_Typing;
