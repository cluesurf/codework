"Reassigning behavior* dynamically switches delegation on a live object"
(| parent* = traits oddball.
   flyingBehavior = (| move = ( 'fly' ) |).
   swimmingBehavior = (| move = ( 'swim' ) |).
   bird = (| behavior* <- flyingBehavior. |).
   demo = (
       | first = bird move. second <- ''. |
       bird behavior: swimmingBehavior.
       second: bird move.
       first, ' -> ', second
   ).
|)
