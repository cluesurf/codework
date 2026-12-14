with Interfaces;
use Interfaces;

procedure Wrapping_Arithmetic with SPARK_Mode => On is
   -- Modular unsigned types wrap modulo 2**8 without trapping on overflow.
   Sum  : constant Unsigned_8 := Unsigned_8'(250) + Unsigned_8'(10);
   Diff : constant Unsigned_8 := Unsigned_8'(2) - Unsigned_8'(5);
begin
   pragma Assert (Sum = 4);
   pragma Assert (Diff = 253);
end Wrapping_Arithmetic;
