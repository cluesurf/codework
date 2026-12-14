"IEEE-754 floating-point arithmetic, Infinity, and NaN"
(| parent* = traits oddball.
   circleArea: radius = ( 3.141592653589793 * radius * radius ).
   demo = (
       | area = circleArea: 2.5. inf = 1.0 / 0.0. nan = 0.0 / 0.0. |
       (nan != nan) && [ area > 19.63 ]
   ).
|)
