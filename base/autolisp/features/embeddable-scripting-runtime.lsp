; AutoLISP runs embedded inside AutoCAD's host runtime (e.g. acedEvaluateLisp)
(defun host-eval-snippet (script-text)
  (eval (read script-text))
)

(setq result (host-eval-snippet "(* 6 7)"))
(princ result) ; 42
