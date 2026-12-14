(def address `Line 1
Line 2`)

(def lines (string/split "\n" address))

(print address)
(print (length lines)) # 2
