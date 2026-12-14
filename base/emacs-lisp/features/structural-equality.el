;;; -*- lexical-binding: t; -*-

(let ((left (record 'node "a" [1 2]))
      (right (record 'node "a" [1 2]))
      (other (record 'node "a" [1 3])))
  (princ (format "same-identity=%S\n" (eq left right)))
  (princ (format "equal-match=%S\n" (equal left right)))
  (princ (format "equal-mismatch=%S\n" (equal left other))))
