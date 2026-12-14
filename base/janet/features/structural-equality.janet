(defn make-node [label children]
  {:label label :children children})

(def left (make-node "a" [1 2]))
(def right (make-node "a" [1 2]))
(def different (make-node "a" [1 3]))

# Immutable structs and tuples compare structurally with `=`.
(print (= left right))     # true
(print (= left different)) # false

# Mutable tables and arrays compare structurally with `deep=`.
(print (deep= @{:label "a" :children @[1 2]} @{:label "a" :children @[1 2]}))
