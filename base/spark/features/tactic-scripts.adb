-- Interactive tactic scripts in SPARK use GNATprove's Why3/Coq library backend:
--   gnatprove -P project.gpr --prover=coq --limit-line=tactic-scripts.adb:10
-- Generated Coq proof file discharges the VC via tactic script:
--   intros. lia. Qed.
procedure Tactic_Scripts with SPARK_Mode => On is
   procedure Lemma_Add_Zero (N : Natural) with
      Ghost,
      Global => null,
      Post   => N + 0 = N
   is
   begin
      null;
   end Lemma_Add_Zero;
begin
   Lemma_Add_Zero (42);
end Tactic_Scripts;
