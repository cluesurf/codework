(defun circle-area (radius)
  (* 3.141592653589793 radius radius)
)

(setq area (circle-area 2.5)) ; 19.634954084936208
(setq inf-check (vl-catch-all-apply '/ (list 1.0 0.0)))
(setq nan-check (vl-catch-all-apply '/ (list 0.0 0.0)))
(princ (list area (vl-catch-all-error-p inf-check) (vl-catch-all-error-p nan-check)))
