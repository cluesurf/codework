NB. Workaround: select./case. matches exact values and boxed integer ranges.
classify_score =: 3 : 0
  select. y
  case. 100 do. 'perfect'
  case. <"0 (80 + i. 20) do. 'strong'
  case. <"0 (60 + i. 20) do. 'passing'
  case. do. 'retry'
  end.
)

r1 =: classify_score 100
r2 =: classify_score 88
r3 =: classify_score 65
r4 =: classify_score 42
ok =: (r1 -: 'perfect') *. (r2 -: 'strong') *. (r3 -: 'passing') *. (r4 -: 'retry')
