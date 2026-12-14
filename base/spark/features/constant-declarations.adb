procedure Constant_Declarations with SPARK_Mode => On is
   Max_Retries : constant := 3;

   function Total_Attempts (Extra : Natural) return Natural is
      (Max_Retries + Extra)
   with
      Pre  => Extra <= Natural'Last - Max_Retries,
      Post => Total_Attempts'Result = 3 + Extra;
begin
   pragma Assert (Total_Attempts (2) = 5);
end Constant_Declarations;
