package body Code with SPARK_Mode => On is

   procedure Lemma_Add_Zero_Left (A : Bounded_Nat) is
   begin
      pragma Assert (Add_Nat (0, A) = A);
   end Lemma_Add_Zero_Left;

   procedure Lemma_Add_Zero_Right (A : Bounded_Nat) is
   begin
      pragma Assert (Add_Nat (A, 0) = A);
   end Lemma_Add_Zero_Right;

   procedure Lemma_Add_Commutativity (A, B : Bounded_Nat) is
   begin
      pragma Assert (Add_Nat (A, B) = Add_Nat (B, A));
   end Lemma_Add_Commutativity;

end Code;
