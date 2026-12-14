"Pass a unary block to applyTwice:To:"
(| parent* = traits oddball.
   applyTwice: fn To: value = (
       fn value: (fn value: value)
   ).
   demo = ( applyTwice: [ | :x | x + 3 ] To: 4 ).
|)
