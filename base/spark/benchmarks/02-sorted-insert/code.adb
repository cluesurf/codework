package body Code with SPARK_Mode => On is

   function Insert_Sorted (X : Integer; Buffer : Sorted_Buffer) return Sorted_Buffer is
      Output : Sorted_Buffer := (Items => (others => 0), Length => Buffer.Length + 1);
      Split  : Buffer_Index := 1;
   begin
      while Split <= Buffer.Length and then Buffer.Items (Split) < X loop
         pragma Loop_Invariant (Split in 1 .. Buffer.Length);
         pragma Loop_Invariant (for all K in 1 .. Split - 1 => Buffer.Items (K) < X);
         pragma Loop_Invariant (for all K in 1 .. Split - 1 => Output.Items (K) = Buffer.Items (K));
         Output.Items (Split) := Buffer.Items (Split);
         Split := Split + 1;
      end loop;

      Output.Items (Split) := X;

      for Index in Split .. Buffer.Length loop
         pragma Loop_Invariant (for all K in 1 .. Split - 1 => Output.Items (K) = Buffer.Items (K));
         pragma Loop_Invariant (Output.Items (Split) = X);
         pragma Loop_Invariant
           (for all K in Split .. Index - 1 => Output.Items (K + 1) = Buffer.Items (K));
         Output.Items (Index + 1) := Buffer.Items (Index);
      end loop;

      return Output;
   end Insert_Sorted;

end Code;
