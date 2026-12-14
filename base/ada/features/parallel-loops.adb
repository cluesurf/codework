-- Ada 2022 data-parallel loop (RM 5.5): compile with -gnat2022.
with Ada.Text_IO;

procedure Parallel_Loops is
   type Int_Array is array (Positive range <>) of Integer;

   function Parallel_Square (Xs : Int_Array) return Int_Array is
      Ys : Int_Array (Xs'Range);
   begin
      parallel for I in Xs'Range loop
         Ys (I) := Xs (I) * Xs (I);
      end loop;
      return Ys;
   end Parallel_Square;

   Squared : constant Int_Array := Parallel_Square (Int_Array'(1, 2, 3, 4, 5, 6));
   Empty   : constant Int_Array := Parallel_Square (Int_Array'(1 .. 0 => 0));
begin
   pragma Assert (Empty'Length = 0);
   for Value of Squared loop
      Ada.Text_IO.Put (Integer'Image (Value));
   end loop;
   Ada.Text_IO.New_Line;
end Parallel_Loops;
