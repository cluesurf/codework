"whileTrue: tests condition block before every iteration"
(| parent* = traits oddball.
   halvings: start = (
       | n <- start. count <- 0. |
       [ n > 1 ] whileTrue: [
           n: n / 2.
           count: count + 1.
       ].
       count
   ).
|)
