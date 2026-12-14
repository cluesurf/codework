(defn double
  ```
  Doubles the numeric input `value`.

  Parameters:
    value - number to multiply by 2

  Returns:
    The product `(* 2 value)`.
  ```
  [value]
  (* 2 value))

(print (double 6))
(print (get-in (curenv) ['double :doc]))
