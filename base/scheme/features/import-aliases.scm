(define-library (json-parser)
  (import (scheme base))
  (export parse)
  (begin
    (define (parse input) "json_ok")))

(define-library (toml-parser)
  (import (scheme base))
  (export parse)
  (begin
    (define (parse input) "toml_ok")))

(import (scheme base)
        (scheme write)
        (rename (json-parser) (parse parse-json))
        (rename (toml-parser) (parse parse-toml)))

(display (parse-json "{}"))
(newline)
(display (parse-toml "a = 1"))
(newline)
