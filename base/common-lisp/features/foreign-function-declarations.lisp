;; Uses CFFI (Common Foreign Function Interface) to bind libc abs().
(asdf:load-system :cffi)

(cffi:defcfun ("abs" c-abs) :int
  (value :int))

(format t "~A~%" (c-abs -42))
(format t "~A~%" (c-abs 17))
