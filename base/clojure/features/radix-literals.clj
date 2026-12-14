(def binary-42 2r101010)
(def octal-42 8r52)
(def hex-42 0x2A)

(println (= 42 binary-42 octal-42 hex-42)) ; => true
(println [binary-42 octal-42 hex-42])      ; => [42 42 42]
