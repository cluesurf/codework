From Coq Require Import Ascii List String.
Import ListNotations.
Open Scope string_scope.

Module csv.
  Definition format (xs : list string) : string := String.concat "," xs.
End csv.

Module tsv.
  Definition tab : string := String "009"%char "".
  Definition format (xs : list string) : string := String.concat tab xs.
End tsv.

Example csv_out : csv.format ["a"; "b"] = "a,b" := eq_refl.
Example tsv_out : tsv.format ["a"; "b"] = "a" ++ tsv.tab ++ "b" := eq_refl.
