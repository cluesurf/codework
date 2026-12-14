theory ExtensibleLiteralsThroughTraits
  imports Main
begin

class from_string =
  fixes from_string :: "string \<Rightarrow> 'a"

datatype email = Email (raw: string)

instantiation email :: from_string
begin

definition from_string_email :: "string \<Rightarrow> email" where
  "from_string_email s = Email s"

instance ..

end

definition contact :: email where
  "contact = from_string ''ada@example.org''"

lemma contact_raw:
  "raw contact = ''ada@example.org''"
  by (simp add: contact_def from_string_email_def)

end
