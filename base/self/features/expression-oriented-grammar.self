"Every expression in Self yields a value, including ifTrue:False:"
(| parent* = traits oddball.
   classifyParity: n = (
       | label = (n % 2) = 0 ifTrue: [ 'even' ] False: [ 'odd' ]. |
       label
   ).
|)
