NB. Local bindings (=.) inside an explicit verb share function scope across blocks.
pick_label =: 3 : 0
  if. y do.
    label =. 'ready'
  else.
    label =. ''
  end.
  label
)

r1 =: pick_label 1   NB. 'ready'
r2 =: pick_label 0   NB. ''
ok =: (r1 -: 'ready') *. (r2 -: '')
