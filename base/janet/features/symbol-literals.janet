# Quoted symbols are interned identifiers compared by identity in constant time.
(def left 'ready)
(def right 'ready)
(def paused 'paused)

(print (symbol? left))     # true
(print (= left right))     # true
(print (= left paused))    # false
