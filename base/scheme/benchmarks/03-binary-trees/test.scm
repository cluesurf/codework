(let* ((dir (path-parent (car (command-line))))
       (code-path (if (string=? dir "") "code.scm" (string-append dir "/code.scm"))))
  (load code-path))

(let* ((args (cdr (command-line)))
       (max-depth (if (null? args) 14 (string->number (car args)))))
  (let-values (((stretch-depth stretch-check depths effective-max long-lived-check)
                (run-trees max-depth)))
    (printf "stretch tree of depth ~a\t check: ~a\n" stretch-depth stretch-check)
    (for-each
     (lambda (entry)
       (printf "~a\t trees of depth ~a\t check: ~a\n"
               (car entry) (cadr entry) (caddr entry)))
     depths)
    (printf "long lived tree of depth ~a\t check: ~a\n" effective-max long-lived-check))
  (flush-output-port (current-output-port)))
