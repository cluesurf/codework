with Ada.Numerics.Big_Numbers.Big_Integers;
use Ada.Numerics.Big_Numbers.Big_Integers;

procedure Arbitrary_Precision_Integers with SPARK_Mode => On is
   function Factorial (N : Natural) return Big_Integer is
      Result : Big_Integer := To_Big_Integer (1);
   begin
      for I in 2 .. N loop
         Result := Result * To_Big_Integer (I);
      end loop;
      return Result;
   end Factorial;

   Power  : constant Big_Integer := To_Big_Integer (2) ** 100;
   Fact30 : constant Big_Integer := Factorial (30);
begin
   pragma Assert (Power = From_String ("1267650600228229401496703205376"));
   pragma Assert (Fact30 = From_String ("265252859812191058636308480000000"));
end Arbitrary_Precision_Integers;
