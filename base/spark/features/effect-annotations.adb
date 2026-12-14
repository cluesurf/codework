procedure Effect_Annotations with SPARK_Mode => On is
   Raises_Div_Zero : exception;

   procedure Divide_Safe
     (A, B     : Integer;
      Quotient : out Integer)
   with
      Global            => null,
      Pre               => not (A = Integer'First and then B = -1),
      Post              => B /= 0 and then Quotient = A / B,
      Exceptional_Cases => (Raises_Div_Zero => B = 0)
   is
   begin
      if B = 0 then
         raise Raises_Div_Zero;
      end if;
      Quotient := A / B;
   end Divide_Safe;

   -- Pure function with an empty Global effect set and no exceptional cases.
   function Add_Exact (A, B : Integer) return Integer is (A + B) with
      Global => null,
      Pre    => A in -10_000 .. 10_000 and then B in -10_000 .. 10_000;

   Result : Integer;
begin
   Divide_Safe (10, 2, Result);
   pragma Assert (Result = 5);
   pragma Assert (Add_Exact (3, 4) = 7);
end Effect_Annotations;
