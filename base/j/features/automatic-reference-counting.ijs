NB. J arrays and locale objects release deterministically once the last reference clears.
log_base_ =: 0 $ a:

coclass 'TrackedBuffer'
create =: 3 : 0
  label =: y
  refs =: 1
)
retain =: 3 : 'refs =: refs + 1'
release =: 3 : 0
  refs =: refs - 1
  if. refs = 0 do.
    log_base_ =: log_base_ , < 'deinit:' , label
    codestroy ''
  end.
)

cocurrent 'base'
first =: 'alpha' conew 'TrackedBuffer'
second =: first [ retain__first ''
release__first ''
after_first =: log
release__second ''
ok =: (0 = # after_first) *. (log -: < 'deinit:alpha')
