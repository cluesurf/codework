(def tail @{:value "tail" :next nil})
(def middle @{:value "middle" :next tail})
(def head @{:value "head" :next middle})

(def weak-references (table/weak-values 4))

(do
  (def orphan-left @{:value "left"})
  (def orphan-right @{:value "right"})
  (put orphan-left :peer orphan-right)
  (put orphan-right :peer orphan-left)
  (put weak-references :left orphan-left)
  (put weak-references :right orphan-right))

(gccollect)

(print (((head :next) :next) :value))       # tail
(print (nil? (weak-references :left)))      # true
(print (nil? (weak-references :right)))     # true
