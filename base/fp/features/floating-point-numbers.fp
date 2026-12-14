# Floating-point area computation and undefined division yielding bottom (?)
Def pi = ~3.141592653589793
Def circleArea = * o [pi, * o [id, id]]

circleArea : 2.5
/ : <1.0, 0.0>
/ : <0.0, 0.0>
