with Ada.Unchecked_Deallocation;

procedure Memory_Safety with SPARK_Mode => On is
   type Int_Array is array (1 .. 8) of Integer;

   type Owned_Vec is record
      Data   : Int_Array := (others => 0);
      Length : Natural range 0 .. 8 := 0;
   end record;

   type Vec_Ptr is access Owned_Vec;

   procedure Free is new Ada.Unchecked_Deallocation (Owned_Vec, Vec_Ptr);

   function Sum_Slice (View : not null access constant Owned_Vec) return Integer with
      Pre => (for all K in 1 .. View.Length => View.Data (K) in -10_000 .. 10_000)
   is
      Total : Integer := 0;
   begin
      for I in 1 .. View.Length loop
         Total := Total + View.Data (I);
      end loop;
      return Total;
   end Sum_Slice;

   Vec   : Vec_Ptr := new Owned_Vec'(Data => (2, 4, 6, others => 0), Length => 3);
   Total : Integer;
begin
   declare
      Read_View : not null access constant Owned_Vec := Vec;
   begin
      Total := Sum_Slice (Read_View);
   end;
   -- Borrow ended: Vec can now be mutated and freed safely without GC.
   Vec.Length := Vec.Length + 1;
   Vec.Data (Vec.Length) := 8;
   pragma Assert (Total = 12 and then Vec.Length = 4);
   Free (Vec);
end Memory_Safety;
