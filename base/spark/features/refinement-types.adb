procedure Refinement_Types with SPARK_Mode => On is
   subtype Non_Zero is Integer with
      Static_Predicate => Non_Zero /= 0;

   function Divide (N : Integer; D : Non_Zero) return Integer with
      Pre  => not (N = Integer'First and then D = -1),
      Post => Divide'Result = N / D
   is
   begin
      return N / D;
   end Divide;
begin
   pragma Assert (Divide (20, 4) = 5);
   -- Divide (20, 0) fails static predicate verification in GNATprove.
end Refinement_Types;
