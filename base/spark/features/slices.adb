procedure Slices with SPARK_Mode => On is
   type Int_Array is array (Natural range <>) of Integer;

   function Sum (Slice : Int_Array) return Integer with
      Pre => Slice'Length <= 100
             and then (for all E of Slice => E in -1_000 .. 1_000)
   is
      Total : Integer := 0;
   begin
      for Value of Slice loop
         Total := Total + Value;
      end loop;
      return Total;
   end Sum;

   Items : constant Int_Array (0 .. 4) := (10, 20, 30, 40, 50);
begin
   -- Zero-copy inclusive slice Items (1 .. 3) spans [20, 30, 40].
   pragma Assert (Sum (Items (1 .. 3)) = 90);
end Slices;
