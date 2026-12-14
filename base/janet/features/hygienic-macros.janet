# `with-syms` binds `temp` to a fresh gensym so it never captures caller `temp`.
(defmacro swap [left right]
  (with-syms [temp]
    ~(do
       (def ,temp ,left)
       (set ,left ,right)
       (set ,right ,temp))))

(var temp 1)
(var other 9)
(swap temp other)

(printf "temp=%d other=%d" temp other) # temp=9 other=1
