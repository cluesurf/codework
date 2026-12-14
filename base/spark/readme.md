# SPARK

SPARK (SPARK 2014) is a formally analyzable subset of Ada designed for safety-critical systems. Package specifications attach `Pre`, `Post`, `Ghost`, and quantified aspect contracts directly to Ada subprograms, which GNATprove translates to Why3 and discharges through SMT solvers alongside dataflow and absence-of-runtime-error checks.

## Implementation notes

- Each benchmark splits package specifications and contracts (`code.ads`) plus verified implementations (`code.adb`) from a verification driver (`test.adb`), with `SPARK_Mode => On` enabled across all units.
- Natural number commutativity verifies overflow-free bounded addition (`Add_Nat`) and ghost lemma procedures for left identity, right identity, and commutativity.
- Sorted insertion uses a fixed-capacity `Sorted_Buffer` record with quantified `Is_Sorted` and `Contains_Value` expression functions and explicit `pragma Loop_Invariant` annotations inside `Insert_Sorted`.
- The mutual exclusion protocol verifies `Safety_Invariant` and `Mutual_Exclusion` across `Initial_State`, `Step_Action`, and `Run_Trace` with loop invariants checked by GNATprove.

## Trade-offs

- Absence-of-runtime-error proof (overflow, range, array bounds, and initialization) is verified together with functional contracts on native Ada code.
- Pointer aliasing and unrestricted dynamic heap allocation are excluded from the SPARK subset, favoring bounded stack-allocated records and arrays.
