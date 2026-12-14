(let* ((dir (path-parent (car (command-line))))
       (code-path (if (string=? dir "") "code.scm" (string-append dir "/code.scm"))))
  (load code-path))

(let* ((args (cdr (command-line)))
       (n (if (null? args) 1000000 (string->number (car args)))))
  (let-values (((count last-prime sum) (sieve-primes n)))
    (printf "~a ~a ~a\n" count last-prime sum))
  (flush-output-port (current-output-port)))
