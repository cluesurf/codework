# Inspect with `(doc add-tax)` in the REPL or render wrapped docs with `doc-format`.
(defn add-tax
  ```
  Calculate total price after applying a percentage tax rate.

  Parameters:
    price - base amount before tax
    rate  - tax percentage (for example 8 for 8 percent)
  ```
  [price rate]
  (+ price (* price (/ rate 100))))

(print (doc-format (get-in (curenv) ['add-tax :doc])))
(print (add-tax 100 8)) # 108
