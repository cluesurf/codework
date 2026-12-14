|| Algebraic sum types are declared with ::=
shape ::= Circle num | Rectangle num num

area :: shape -> num
area (Circle radius)         = pi * radius * radius
area (Rectangle width height) = width * height

circle_area :: num
circle_area = area (Circle 2.0)

rect_area :: num
rect_area = area (Rectangle 3.0 4.0)
