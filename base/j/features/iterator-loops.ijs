NB. for_word. iterates over every item in a boxed collection without manual indexing.
total_chars =: 3 : 0
  total =. 0
  for_word. y do.
    total =. total + # > word
  end.
  total
)

words =: 'ant' ; 'bear' ; 'cat'
r1 =: total_chars words      NB. 10
r2 =: total_chars 0 $ a:     NB. 0
ok =: (r1 = 10) *. (r2 = 0)
