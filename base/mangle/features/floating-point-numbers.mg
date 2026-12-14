Decl circle_area(Radius, Area) bound [/float64, /float64].

radius(2.5).

circle_area(R, Area) :-
  radius(R),
  R2 = fn:float:mult(R, R),
  Area = fn:float:mult(3.141592653589793, R2).
