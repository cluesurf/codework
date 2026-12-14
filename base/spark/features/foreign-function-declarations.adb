with Interfaces.C;
use type Interfaces.C.int;

procedure Foreign_Function_Declarations with SPARK_Mode => On is
   function C_Abs (Value : Interfaces.C.int) return Interfaces.C.int with
      Import,
      Convention    => C,
      External_Name => "abs",
      Pre           => Value > Interfaces.C.int'First;
begin
   pragma Assert (C_Abs (-42) = 42);
   pragma Assert (C_Abs (17) = 17);
end Foreign_Function_Declarations;
