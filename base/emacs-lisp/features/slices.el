;;; -*- lexical-binding: t; -*-
(require 'seq)

(let* ((items [10 20 30 40 50])
       (middle (seq-subseq items 1 4))
       (total (seq-reduce #'+ middle 0)))
  (princ (format "slice=%S sum=%d\n" middle total)))
