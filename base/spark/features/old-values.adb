procedure Old_Values with SPARK_Mode => On is
   type Counter_Record is record
      Value : Integer := 0;
   end record;

   procedure Bump (Counter : in out Counter_Record; Delta_Val : Integer) with
      Pre  => Counter.Value in -10_000 .. 10_000
              and then Delta_Val in -10_000 .. 10_000,
      Post => Counter.Value = Counter.Value'Old + Delta_Val
   is
   begin
      Counter.Value := Counter.Value + Delta_Val;
   end Bump;

   Counter : Counter_Record := (Value => 10);
begin
   Bump (Counter, 3);
   pragma Assert (Counter.Value = 13);
end Old_Values;
