with Interfaces.C;
use type Interfaces.C.int;

procedure External_Symbol_Naming with SPARK_Mode => On is
   function Compute_Total
     (A, B : Interfaces.C.int) return Interfaces.C.int
   with
      Export,
      Convention    => C,
      External_Name => "math_sum_v1",
      Pre           => A in -10_000 .. 10_000 and then B in -10_000 .. 10_000;

   function Compute_Total
     (A, B : Interfaces.C.int) return Interfaces.C.int is
   begin
      return A + B;
   end Compute_Total;
begin
   pragma Assert (Compute_Total (11, 9) = 20);
end External_Symbol_Naming;
