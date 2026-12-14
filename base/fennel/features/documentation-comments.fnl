;; Fennel attaches the docstring after the parameter vector to compiler metadata.
(fn double [number]
  "Return twice the given integer `number`.
Parameters:
  number - integer to scale
Returns:
  number * 2"
  (* number 2))

(print (double 6))
