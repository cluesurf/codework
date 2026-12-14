NB. Single-quoted strings hold double quotes directly; LF is concatenated from a.
lf =: 10 { a.
greeting =: 'Hello, "world"' , lf
escaped_single =: 'It''s quoted'

len =: # greeting
ends_with_lf =: ({: greeting) = lf
ok =: (len = 15) *. ends_with_lf
