# Janet supports 0x for hex and Nr<digits> for any base from 2 through 36.
(def binary-value 2r101010)
(def octal-value 8r52)
(def hex-value 0x2A)

(print (= binary-value octal-value hex-value 42)) # true
(printf "%d %d %d" binary-value octal-value hex-value)
