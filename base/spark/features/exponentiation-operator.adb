procedure Exponentiation_Operator with SPARK_Mode => On is
   -- Ada requires parentheses for chained ** and binds ** tighter than unary -.
   Power_Tower  : constant Integer := 2 ** (3 ** 2);
   Neg_Square   : constant Integer := -2 ** 2;
   Three_Fourth : constant Integer := 3 ** 4;
begin
   pragma Assert (Power_Tower = 512);
   pragma Assert (Neg_Square = -4);
   pragma Assert (Three_Fourth = 81);
end Exponentiation_Operator;
