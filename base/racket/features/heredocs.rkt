#lang racket

(define sql
  #<<SQL
SELECT id
FROM users
SQL
  )

(displayln (string-split sql "\n"))
(displayln (string-contains? sql "SQL"))
