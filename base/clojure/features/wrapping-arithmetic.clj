(defn wrapping-add-u8 [a b]
  (bit-and (unchecked-add a b) 0xFF))

(defn wrapping-sub-u8 [a b]
  (bit-and (unchecked-subtract a b) 0xFF))

(println (wrapping-add-u8 250 10))         ; => 4
(println (wrapping-sub-u8 2 5))            ; => 253
(println (unchecked-add Long/MAX_VALUE 1)) ; => -9223372036854775808
