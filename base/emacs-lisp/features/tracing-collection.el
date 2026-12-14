;;; -*- lexical-binding: t; -*-
(require 'cl-lib)

(cl-defstruct node value next)

(defun make-orphan-weak-table ()
  (let ((a (make-node :value "orphanA"))
        (b (make-node :value "orphanB"))
        (weak (make-hash-table :weakness 'value)))
    (setf (node-next a) b
          (node-next b) a)
    (puthash 'a a weak)
    (puthash 'b b weak)
    weak))

(let* ((head (make-node :value "head"
                        :next (make-node :value "middle"
                                         :next (make-node :value "tail"))))
       (weak-orphans (make-orphan-weak-table)))
  (garbage-collect)
  (princ (format "tail=%s orphanA=%S orphanB=%S\n"
                 (node-value (node-next (node-next head)))
                 (gethash 'a weak-orphans)
                 (gethash 'b weak-orphans))))
