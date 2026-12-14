"Hot loops dynamically tier up via Self's optimizing JIT and PICs"
(| parent* = traits oddball.
   sumStep: n = (
       | total <- 0. i <- 1. |
       [ i <= n ] whileTrue: [
           total: total + i.
           i: i + 1.
       ].
       total
   ).
   demo = ( sumStep: 100000 ).
|)
