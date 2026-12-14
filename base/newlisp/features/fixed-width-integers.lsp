(set 'small-bytes (pack "c" 127))
(set 'port-bytes (pack "u" 65535))
(set 'counter-bytes (pack "Ld" 1000000000000))

(println (list (first (unpack "c" small-bytes)) (length small-bytes)))
(println (list (first (unpack "u" port-bytes)) (length port-bytes)))
(println (list (first (unpack "Ld" counter-bytes)) (length counter-bytes)))
