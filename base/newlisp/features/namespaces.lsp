(context 'csv)
(define (format items)
  (join (map string items) ","))
(context MAIN)

(context 'tsv)
(define (format items)
  (join (map string items) "\t"))
(context MAIN)

(println (csv:format '("ada" 42)))
(println (tsv:format '("ada" 42)))
