procedure Line_Comments with SPARK_Mode => On is
   -- Compute twice the input integer while avoiding signed overflow.
   function Double_Value (N : Integer) return Integer with
      Pre  => N in Integer'First / 2 .. Integer'Last / 2,
      Post => Double_Value'Result = 2 * N
   is
   begin
      return 2 * N; -- Multiply input by 2
   end Double_Value;
begin
   pragma Assert (Double_Value (6) = 12);
   pragma Assert (Double_Value (-3) = -6);
end Line_Comments;
