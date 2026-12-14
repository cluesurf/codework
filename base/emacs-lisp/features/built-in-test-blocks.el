;;; -*- lexical-binding: t; -*-
;; Run inline ERT tests with:
;;   emacs --batch -l ert -l built-in-test-blocks.el -f ert-run-tests-batch-and-exit
(require 'ert)

(defun add (a b)
  (+ a b))

(ert-deftest add-integers-test ()
  (should (= (add 2 3) 5)))
