(define-library (math-internal)
  (import (scheme base))
  (export clamp)
  (begin
    (define (clamp value low high)
      (max low (min value high)))))

(define-library (prelude)
  (import (math-internal))
  (export clamp))

(import (scheme base)
        (scheme write)
        (prelude))

(display (clamp 15 0 10))
(newline)
(display (clamp -2 0 10))
(newline)
