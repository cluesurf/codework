;;; -*- lexical-binding: t; -*-

(let ((left 'ready)
      (right 'ready)
      (other 'paused))
  (princ (format "same=%S\n" (eq left right)))
  (princ (format "distinct=%S\n" (eq left other))))
