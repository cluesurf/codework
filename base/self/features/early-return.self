"Return immediately on the first even element with ^"
(| parent* = traits oddball.
   firstEven: nums = (
       nums do: [ | :n |
           (n % 2) = 0 ifTrue: [ ^ n ]
       ].
       -1
   ).
|)
