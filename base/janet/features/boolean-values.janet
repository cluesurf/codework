(def is-ready true)
(def has-error false)

(print (and is-ready (not has-error))) # true
(print (or (not is-ready) has-error))  # false
(print (or false (> 3 5)))             # false
(print (= (type true) :boolean))       # true
(print (boolean? 1))                   # false
