(in-package "ACL2")
(include-book "centaur/fty/top" :dir :system)

;; Workaround: FTY deftagsum models algebraic sum types with exhaustive case.
(fty::deftagsum shape
  (:circle ((radius rationalp)))
  (:rectangle ((width rationalp)
               (height rationalp))))

(defun shape-area (s)
  (declare (xargs :guard (shape-p s)))
  (shape-case s
    (:circle (* 314159265/100000000 (* s.radius s.radius)))
    (:rectangle (* s.width s.height))))

(defthm shape-area-samples
  (and (equal (shape-area (shape-circle 2)) 62831853/5000000)
       (equal (shape-area (shape-rectangle 3 4)) 12)))
