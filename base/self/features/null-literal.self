"Dedicated nil object distinct from empty string or zero"
(| parent* = traits oddball.
   nickname <- nil.
   displayName: name = (
       name == nil ifTrue: [ 'guest' ] False: [ name ]
   ).
   demo = ( displayName: nickname ).
|)
