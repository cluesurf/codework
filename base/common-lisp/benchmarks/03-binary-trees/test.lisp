(load (merge-pathnames "code.lisp" *load-truename*))

(let* ((args (cdr sb-ext:*posix-argv*))
       (max-depth (if args (parse-integer (car args)) 14)))
  (multiple-value-bind (stretch-depth stretch-check depths effective-max long-lived-check)
      (run-trees max-depth)
    (format t "stretch tree of depth ~D~C check: ~D~%"
            stretch-depth #\Tab stretch-check)
    (dolist (entry depths)
      (format t "~D~C trees of depth ~D~C check: ~D~%"
              (first entry) #\Tab (second entry) #\Tab (third entry)))
    (format t "long lived tree of depth ~D~C check: ~D~%"
            effective-max #\Tab long-lived-check)))
(finish-output)
