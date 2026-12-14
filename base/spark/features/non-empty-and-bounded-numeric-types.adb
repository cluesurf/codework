procedure Non_Empty_And_Bounded_Numeric_Types with SPARK_Mode => On is
   subtype Percentage is Integer range 0 .. 100;

   function Scale_Score (P : Percentage) return Percentage is (P);
begin
   pragma Assert (Scale_Score (75) = 75);
   -- Scale_Score (120) fails compile-time and SPARK range verification.
end Non_Empty_And_Bounded_Numeric_Types;
