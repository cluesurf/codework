with Ada.Text_IO;

procedure Array_Bounds_Checking is
   type Int_Array is array (Natural range <>) of Integer;

   function Read_At (Nums : Int_Array; Index : Natural) return Integer is
   begin
      return Nums (Index);
   end Read_At;

   Nums : constant Int_Array (0 .. 2) := (10, 20, 30);
begin
   Ada.Text_IO.Put_Line (Integer'Image (Read_At (Nums, 2)));
   begin
      Ada.Text_IO.Put_Line (Integer'Image (Read_At (Nums, 5)));
   exception
      when Constraint_Error =>
         Ada.Text_IO.Put_Line ("index out of bounds");
   end;
end Array_Bounds_Checking;
