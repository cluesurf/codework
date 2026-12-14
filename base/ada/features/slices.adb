with Ada.Text_IO;

procedure Slices is
   type Int_Array is array (Natural range <>) of Integer;

   function Sum (View : Int_Array) return Integer is
      Total : Integer := 0;
   begin
      for Value of View loop
         Total := Total + Value;
      end loop;
      return Total;
   end Sum;

   Items : constant Int_Array (0 .. 4) := (10, 20, 30, 40, 50);
begin
   -- Zero-copy contiguous slice covering indices 1 through 3 ([20, 30, 40]).
   Ada.Text_IO.Put_Line (Integer'Image (Sum (Items (1 .. 3))));
end Slices;
