(in-package "ACL2")

(defstobj nums
  (elem :type (array integer (3)) :initially 0))

;; Guard checks enforce 0 <= index < 3; calling (read-at nums 5) raises
;; a guard/bounds violation instead of reading out-of-range memory.
(defun read-at (nums index)
  (declare (xargs :stobjs nums
                  :guard (and (natp index) (< index 3))))
  (elemi index nums))

(defun demo-valid-read (nums)
  (declare (xargs :stobjs nums))
  (let* ((nums (update-elemi 0 10 nums))
         (nums (update-elemi 1 20 nums))
         (nums (update-elemi 2 30 nums)))
    (mv (read-at nums 2) nums)))
