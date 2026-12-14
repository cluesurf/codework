procedure Ghost_State with SPARK_Mode => On is
   type Int_Array is array (1 .. 8) of Integer;

   type Bounded_Stack is record
      Data : Int_Array := (others => 0);
      Size : Natural range 0 .. 8 := 0;
   end record;

   -- Ghost history mirrors pushed values for proofs and is erased at compile time.
   History  : Int_Array := (others => 0) with Ghost;
   Hist_Len : Natural range 0 .. 8 := 0 with Ghost;

   function Top (S : Bounded_Stack) return Integer is (S.Data (S.Size)) with
      Pre => S.Size > 0;

   procedure Push (S : in out Bounded_Stack; X : Integer) with
      Pre  => S.Size < 8 and then Hist_Len = S.Size,
      Post => S.Size = S.Size'Old + 1
              and then Hist_Len = S.Size
              and then Top (S) = History (Hist_Len)
   is
   begin
      S.Size := S.Size + 1;
      S.Data (S.Size) := X;
      Hist_Len := Hist_Len + 1;
      History (Hist_Len) := X;
   end Push;

   Stack : Bounded_Stack;
begin
   Push (Stack, 10);
   pragma Assert (Top (Stack) = History (Hist_Len));
end Ghost_State;
