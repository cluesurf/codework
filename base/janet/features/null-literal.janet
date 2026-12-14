(def nickname nil)

(defn display-name [value]
  (if (nil? value)
    "guest"
    value))

(print (display-name nickname)) # guest
(print (display-name "Ada"))    # Ada
(print (nil? ""))               # false
(print (nil? 0))                # false
