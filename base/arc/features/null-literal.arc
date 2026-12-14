(def display-name (nickname)
  (if (is nickname nil) "guest" nickname))

(let nickname nil
  (prn (display-name nickname))
  (prn (display-name "")))
