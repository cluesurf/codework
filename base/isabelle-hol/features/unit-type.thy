theory UnitType
  imports Main
begin

definition record_ping :: "unit \<Rightarrow> unit" where
  "record_ping _ = ()"

definition verify_unit :: bool where
  "verify_unit = (let result = record_ping () in result = ())"

lemma unit_unique:
  "verify_unit \<and> (\<forall>u :: unit. u = ())"
  by (simp add: verify_unit_def record_ping_def)

value "verify_unit"

end
