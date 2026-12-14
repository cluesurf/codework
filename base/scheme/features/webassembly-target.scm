; Compile to WebAssembly with Guile Hoot:
;   guild compile-wasm -o add.wasm webassembly-target.scm
(define-library (math-wasm)
  (import (scheme base))
  (export add)
  (begin
    (define (add a b)
      (+ a b))))

(import (scheme base)
        (scheme write)
        (math-wasm))

(display (add 20 22))
(newline)
