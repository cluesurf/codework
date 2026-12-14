(in-package "ACL2")

(defun active-value ()
  #| Outer disabled region
     #| Inner disabled expression: (+ 10 20) |#
     Still inside outer block comment: (* 99 99) |#
  42)

(defthm active-value-returns-42
  (equal (active-value) 42))
