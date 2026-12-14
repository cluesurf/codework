procedure Read_Frames with SPARK_Mode => On is
   Box_A : Integer := 3;
   Box_B : Integer := 4;
   Box_C : Integer := 10;

   -- Global Input restricts Box_Sum to reading only Box_A and Box_B.
   function Box_Sum return Integer with
      Global => (Input => (Box_A, Box_B)),
      Pre    => Box_A in -10_000 .. 10_000 and then Box_B in -10_000 .. 10_000,
      Post   => Box_Sum'Result = Box_A + Box_B
   is
   begin
      return Box_A + Box_B;
   end Box_Sum;

   Before : constant Integer := Box_Sum;
begin
   Box_C := 99;
   pragma Assert (Box_C = 99);
   pragma Assert (Box_Sum = Before);
end Read_Frames;
