"Self enforces memory safety via managed references and bounds-checked collections"
(| parent* = traits oddball.
   demo = (
       | nums = list copyRemoveAll. sum <- 0. |
       nums addLast: 10.
       nums addLast: 20.
       nums addLast: 30.
       nums do: [ | :n | sum: sum + n ].
       nums addLast: 40.
       sum
   ).
|)
