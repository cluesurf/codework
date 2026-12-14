with Ada.Unchecked_Conversion;
with Interfaces;
use Interfaces;

procedure Shift_Operators with SPARK_Mode => On is
   function To_Signed is new Ada.Unchecked_Conversion (Unsigned_32, Integer_32);

   Left_Val    : constant Unsigned_32 := Shift_Left (Unsigned_32'(3), 2);
   Bits_Neg16  : constant Unsigned_32 := Unsigned_32'Mod (-16);
   Arith_Right : constant Integer_32 :=
     To_Signed (Shift_Right_Arithmetic (Bits_Neg16, 2));
   Logic_Right : constant Unsigned_32 := Shift_Right (Bits_Neg16, 2);
begin
   pragma Assert (Left_Val = 12);
   pragma Assert (Arith_Right = -4);
   pragma Assert (Logic_Right = 1_073_741_820);
end Shift_Operators;
