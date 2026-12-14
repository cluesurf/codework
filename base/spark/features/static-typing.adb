procedure Static_Typing with SPARK_Mode => On is
   function Line_Total (Unit_Price, Quantity : Natural) return Natural is
      (Unit_Price * Quantity)
   with
      Pre  => Unit_Price <= 10_000 and then Quantity <= 10_000,
      Post => Line_Total'Result = Unit_Price * Quantity;
begin
   pragma Assert (Line_Total (15, 3) = 45);
end Static_Typing;
