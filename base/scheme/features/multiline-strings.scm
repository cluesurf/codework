(import (scheme base)
        (scheme write))

(define address
  "Line 1
Line 2")

(define (count-lines text)
  (let loop ((index 0) (count 1))
    (if (= index (string-length text))
        count
        (loop (+ index 1)
              (if (char=? (string-ref text index) #\newline)
                  (+ count 1)
                  count)))))

(display address)
(newline)
(display (count-lines address))
(newline)
