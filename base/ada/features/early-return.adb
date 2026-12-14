with Ada.Text_IO;

procedure Early_Return is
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
begin
   Ada.Text_IO.Put_Line (Integer'Image (First_Even (Int_Array'(1, 3, 8, 10))));
   Ada.Text_IO.Put_Line (Integer'Image (First_Even (Int_Array'(1, 3, 5))));
end Early_Return;
