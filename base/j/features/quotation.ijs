NB. Tying verbs into a gerund preserves an unevaluated syntactic AST as boxed data.
form =: + ` (1"_) ` (2"_)

form_len =: # form
head_sym =: > 0 { form
ok =: (form_len = 3) *. (head_sym -: '+')
