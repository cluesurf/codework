with Code; use Code;

procedure Test with SPARK_Mode => On is
begin
   Lemma_Add_Zero_Left (3);
   Lemma_Add_Zero_Right (3);
   Lemma_Add_Commutativity (2, 3);
   pragma Assert (Add_Nat (3, 0) = 3);
   pragma Assert (Add_Nat (2, 3) = Add_Nat (3, 2));
end Test;
