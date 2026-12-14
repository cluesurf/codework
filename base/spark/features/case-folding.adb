procedure Case_Folding with SPARK_Mode => On is
   function Run_Counter return Natural with
      Post => Run_Counter'Result = 2
   is
      TotalCount : Natural := 0;
   begin
      totalcount := totalcount + 1;
      totalcount := totalcount + 1;
      return TOTALCOUNT;
   end Run_Counter;

   Result : constant Natural := Run_Counter;
begin
   pragma Assert (Result = 2);
end Case_Folding;
