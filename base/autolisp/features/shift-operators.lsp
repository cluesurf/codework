(setq shl (lsh 3 2))         ; 12
(setq ashr (/ -16 4))        ; -4 (sign-preserving arithmetic shift)
(setq lshr (lsh -16 -2))     ; 1073741820 (logical unsigned 32-bit right shift)

(princ (list shl ashr lshr))
