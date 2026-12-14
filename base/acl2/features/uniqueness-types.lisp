(in-package "ACL2")

;; Single-threaded objects (stobjs) enforce linear uniqueness statically:
;; update-slotsi mutates in place while rejecting any reuse of old arr.
(defstobj arr
  (slots :type (array integer (3)) :initially 0))

(defun update-slot (arr index value)
  (declare (xargs :stobjs arr
                  :guard (and (natp index) (< index 3) (integerp value))))
  (update-slotsi index value arr))

(defun demo-unique-update (arr)
  (declare (xargs :stobjs arr))
  (let* ((arr (update-slot arr 0 10))
         (arr (update-slot arr 1 20))
         (arr (update-slot arr 2 30))
         (arr (update-slot arr 1 99)))
    (mv (list (slotsi 0 arr) (slotsi 1 arr) (slotsi 2 arr)) arr)))
