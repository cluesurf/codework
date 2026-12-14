(let* ((dir (path-parent (car (command-line))))
       (code-path (if (string=? dir "") "code.scm" (string-append dir "/code.scm"))))
  (load code-path))

(display (greet))
(newline)
(flush-output-port (current-output-port))
