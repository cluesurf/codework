(import (scheme base)
        (scheme write))

(define (sum-all . numbers)
  (let loop ((remaining numbers) (total 0))
    (if (null? remaining)
        total
        (loop (cdr remaining) (+ total (car remaining))))))

(display (sum-all 1 2 3 4))
(newline)
(display (sum-all))
(newline)
