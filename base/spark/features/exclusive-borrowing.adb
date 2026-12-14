with Ada.Unchecked_Deallocation;

procedure Exclusive_Borrowing with SPARK_Mode => On is
   type Int_Array is array (1 .. 8) of Integer;

   type Bounded_List is record
      Items  : Int_Array := (others => 0);
      Length : Natural range 0 .. 8 := 0;
   end record;

   type List_Ptr is access Bounded_List;

   procedure Free is new Ada.Unchecked_Deallocation (Bounded_List, List_Ptr);

   procedure Append_Value
     (List  : not null access Bounded_List;
      Value : Integer)
   with
      Pre  => List.Length < 8,
      Post => List.Length = List.Length'Old + 1
              and then List.Items (List.Length) = Value
   is
   begin
      List.Length := List.Length + 1;
      List.Items (List.Length) := Value;
   end Append_Value;

   Data : List_Ptr := new Bounded_List'(Items => (1, 2, others => 0), Length => 2);
begin
   declare
      Mut_Borrow : not null access Bounded_List := Data;
   begin
      -- Data cannot be read or written through any alias while Mut_Borrow is live.
      Append_Value (Mut_Borrow, 9);
   end;
   pragma Assert (Data.Length = 3 and then Data.Items (3) = 9);
   Free (Data);
end Exclusive_Borrowing;
