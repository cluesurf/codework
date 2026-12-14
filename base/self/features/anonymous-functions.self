"Block closure capturing step from makeAdder:"
(| parent* = traits oddball.
   makeAdder: step = ( [ | :n | n + step ] ).
   demo = (
       | addFive = makeAdder: 5. |
       addFive value: 7
   ).
|)
