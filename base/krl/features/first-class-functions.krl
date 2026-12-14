; Store functions in a list and apply each sequentially to 3
(DEFINEQ (addOne (x) (IPLUS x 1)))
(DEFINEQ (square (x) (ITIMES x x)))

(SETQ ops (LIST (FUNCTION addOne) (FUNCTION square)))
(SETQ acc 3)
(MAPC ops (FUNCTION (LAMBDA (fn) (SETQ acc (APPLY* fn acc)))))
acc ; => 16
