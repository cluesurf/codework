NB. Multi-line noun blocks preserve literal line breaks without escape sequences.
address =: 0 : 0
Line 1
Line 2
)

lines =: <;._2 address
line_count =: # lines
ok =: (line_count = 2) *. (lines -: 'Line 1' ; 'Line 2')
