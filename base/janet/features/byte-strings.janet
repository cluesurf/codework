# Janet strings are immutable byte sequences, not decoded Unicode arrays.
(def magic "PNG\x0A")
(def octets (string/bytes magic))

(print (length magic)) # 4
(pp octets)            # (80 78 71 10)
(print (magic 0))      # 80
(print (magic 3))      # 10
