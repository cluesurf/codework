procedure Early_Return with SPARK_Mode => On is
   type Int_Array is array (Positive range <>) of Integer;

   function First_Even (Nums : Int_Array) return Integer is
   begin
      for Value of Nums loop
         if Value mod 2 = 0 then
            return Value;
         end if;
      end loop;
      return -1;
   end First_Even;

   Sample_A : constant Int_Array := (1, 3, 8, 10);
   Sample_B : constant Int_Array := (1, 3, 5);
begin
   pragma Assert (First_Even (Sample_A) = 8);
   pragma Assert (First_Even (Sample_B) = -1);
end Early_Return;
