"Persist live object heap to world.snap and resume with state intact"
(| parent* = traits oddball.
   saveSession = (
       lobby _AddSlots: (| sessionCounter <- 42 |).
       memory writeSnapshot: 'world.snap'.
   ).
   "Relaunching Self -s world.snap immediately reads lobby sessionCounter = 42"
|)
