(define-library (csv)
  (import (scheme base))
  (export format)
  (begin
    (define (format fields)
      (if (null? fields) ""
          (let loop ((rest (cdr fields)) (output (car fields)))
            (if (null? rest) output
                (loop (cdr rest) (string-append output "," (car rest)))))))))

(define-library (tsv)
  (import (scheme base))
  (export format)
  (begin
    (define (format fields)
      (if (null? fields) ""
          (let loop ((rest (cdr fields)) (output (car fields)))
            (if (null? rest) output
                (loop (cdr rest) (string-append output "\t" (car rest)))))))))

(import (scheme base)
        (scheme write)
        (prefix (csv) csv:)
        (prefix (tsv) tsv:))

(display (csv:format '("a" "b")))
(newline)
(display (tsv:format '("a" "b")))
(newline)
