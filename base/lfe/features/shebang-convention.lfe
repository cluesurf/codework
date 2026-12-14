#!/usr/bin/env lfescript

;; Executed directly by the OS loader; lfescript skips line 1 and invokes main/1.
(defun main (_args)
  (io:format "ok~n")
  'ok)
