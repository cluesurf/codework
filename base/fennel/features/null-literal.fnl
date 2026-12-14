(local nickname nil)

(fn display-name [value]
  (if (= value nil) "guest" value))

(print (display-name nickname))
(print (display-name "Ada"))
