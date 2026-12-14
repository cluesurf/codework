(in-package "ACL2")

;; LET forms an expression block: width and height exist only inside it,
;; and the block evaluates directly to its body (* width height).
(defconst *area*
  (let ((width 6)
        (height 7))
    (* width height)))

(defthm area-equals-42
  (equal *area* 42))
