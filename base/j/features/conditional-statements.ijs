NB. Structured if./elseif./else./end. executes exactly one branch block.
record_sign =: 4 : 0
  if. x > 0 do.
    y , < 'pos'
  elseif. x = 0 do.
    y , < 'zero'
  else.
    y , < 'neg'
  end.
)

r1 =: 4 record_sign 0 $ a:
r2 =: 0 record_sign 0 $ a:
r3 =: _9 record_sign 0 $ a:
ok =: (r1 -: < 'pos') *. (r2 -: < 'zero') *. (r3 -: < 'neg')
