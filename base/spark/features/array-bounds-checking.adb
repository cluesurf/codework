procedure Array_Bounds_Checking with SPARK_Mode => On is
   type Int_Array is array (Natural range <>) of Integer;

   function Read_At (Nums : Int_Array; Index : Natural) return Integer with
      Pre => Index in Nums'Range
   is
   begin
      return Nums (Index);
   end Read_At;

   Nums : constant Int_Array (0 .. 2) := (10, 20, 30);
begin
   pragma Assert (Read_At (Nums, 2) = 30);
   -- Read_At (Nums, 5) fails SPARK bounds verification and traps at runtime.
end Array_Bounds_Checking;
