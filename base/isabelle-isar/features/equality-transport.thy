theory EqualityTransport
  imports Main
begin

lemma transport_vec:
  assumes eq: "n = m"
    and v: "length (xs :: int list) = n"
  shows "length xs = m"
  using eq v by (rule subst)

end
