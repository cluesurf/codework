(def left-shifted (blshift 3 2))
(def arithmetic-right (brshift -16 2))
(def unsigned-right (brushift -16 2))

(print left-shifted)     # 12
(print arithmetic-right) # -4
(print unsigned-right)   # 1073741820
