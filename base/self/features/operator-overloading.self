"Binary message + defined directly on a 2D vector prototype"
(| parent* = traits oddball.
   vec2 = (|
       parent* = traits clonable.
       x <- 0.
       y <- 0.
       x: nx Y: ny = ( | v = copy. | v x: nx. v y: ny. v ).
       + other = ( x: (x + other x) Y: (y + other y) ).
   |).
   demo = ( (vec2 x: 1 Y: 2) + (vec2 x: 3 Y: 4) ).
|)
