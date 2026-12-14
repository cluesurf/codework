"addBase resolves base from its defining object rather than the caller"
(| parent* = traits oddball.
   base = 10.
   addBase: x = ( x + base ).
   caller = (
       | base = 100. |
       addBase: 5
   ).
|)
