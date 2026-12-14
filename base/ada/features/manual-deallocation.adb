with Ada.Text_IO;
with Ada.Unchecked_Deallocation;

procedure Manual_Deallocation is
   type Int_Array is array (Positive range <>) of Integer;
   type Int_Array_Access is access Int_Array;

   procedure Free is new Ada.Unchecked_Deallocation (Int_Array, Int_Array_Access);

   Data  : Int_Array_Access := new Int_Array'(5, 10, 15, 20);
   Total : Integer := 0;
begin
   for Value of Data.all loop
      Total := Total + Value;
   end loop;
   Free (Data);
   pragma Assert (Data = null);
   Ada.Text_IO.Put_Line (Integer'Image (Total));
end Manual_Deallocation;
