procedure Fixed_Point_Types with SPARK_Mode => On is
   type Money is delta 0.01 range 0.00 .. 1000.00;

   Total   : constant Money := Money'(12.50) + Money'(3.75);
   Doubled : constant Money := Money'(10.00) * 2;
begin
   pragma Assert (Total = 16.25);
   pragma Assert (Doubled = 20.00);
end Fixed_Point_Types;
