NB. goto_cleanup. jumps directly to label_cleanup., skipping intervening checks.
process =: 4 : 0
  status =. 'ok'
  if. -. x do.
    status =. 'err1'
    goto_cleanup.
  end.
  if. -. y do.
    status =. 'err2'
    goto_cleanup.
  end.
  label_cleanup.
  status , '+cleaned'
)

r1 =: 1 process 1   NB. 'ok+cleaned'
r2 =: 0 process 1   NB. 'err1+cleaned'
ok =: (r1 -: 'ok+cleaned') *. (r2 -: 'err1+cleaned')
