"Caret ^ inside a block unwinds do: and returns directly from findNegative:"
(| parent* = traits oddball.
   findNegative: nums = (
       nums do: [ | :n |
           n < 0 ifTrue: [ ^ n ]
       ].
       nil
   ).
|)
