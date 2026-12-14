with Ada.Unchecked_Deallocation;

procedure Manual_Deallocation with SPARK_Mode => On is
   type Int_Array is array (1 .. 4) of Integer;
   type Int_Array_Ptr is access Int_Array;

   procedure Free is new Ada.Unchecked_Deallocation (Int_Array, Int_Array_Ptr);

   Buffer : Int_Array_Ptr := new Int_Array'(5, 10, 15, 20);
   Total  : Integer := 0;
begin
   for Value of Buffer.all loop
      Total := Total + Value;
   end loop;
   Free (Buffer);
   pragma Assert (Total = 50 and then Buffer = null);
end Manual_Deallocation;
