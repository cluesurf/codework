procedure Decreases_Clauses with SPARK_Mode => On is
   function Ack (M, N : Natural) return Natural with
      Pre                => M <= 3 and then N <= 10,
      Subprogram_Variant => (Decreases => M, Decreases => N)
   is
   begin
      if M = 0 then
         return N + 1;
      elsif N = 0 then
         return Ack (M - 1, 1);
      else
         return Ack (M - 1, Ack (M, N - 1));
      end if;
   end Ack;
begin
   pragma Assert (Ack (2, 3) = 9);
end Decreases_Clauses;
