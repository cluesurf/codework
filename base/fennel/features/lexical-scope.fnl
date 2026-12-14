(local base 10)

(fn add-base [value]
  (+ value base))

(fn call-with-local-base []
  (local base 100)
  (add-base 5))

(print (call-with-local-base))
