package Code with SPARK_Mode => On is

   subtype Bounded_Nat is Natural range 0 .. 1_000_000;

   function Add_Nat (A, B : Bounded_Nat) return Natural is (A + B);

   procedure Lemma_Add_Zero_Left (A : Bounded_Nat) with
     Ghost,
     Post => Add_Nat (0, A) = A;

   procedure Lemma_Add_Zero_Right (A : Bounded_Nat) with
     Ghost,
     Post => Add_Nat (A, 0) = A;

   procedure Lemma_Add_Commutativity (A, B : Bounded_Nat) with
     Ghost,
     Post => Add_Nat (A, B) = Add_Nat (B, A);

end Code;
