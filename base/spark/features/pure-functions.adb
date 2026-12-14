procedure Pure_Functions with SPARK_Mode => On is
   function Square_Sum (A, B : Integer) return Integer with
      Global => null,
      Pre    => A in -10_000 .. 10_000 and then B in -10_000 .. 10_000,
      Post   => Square_Sum'Result = A * A + B * B
   is
   begin
      -- Any I/O or global mutation inside Square_Sum fails Global => null proof.
      return A * A + B * B;
   end Square_Sum;
begin
   pragma Assert (Square_Sum (3, 4) = 25);
end Pure_Functions;
