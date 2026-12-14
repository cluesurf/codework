(setv positive-floor (// 7 2))
(setv negative-floor (// -7 2))
(setv both-negative (// -7 -2))
(setv truncated (int (/ -7 2)))

(assert (= positive-floor 3))
(assert (= negative-floor -4))
(assert (= both-negative 3))
(print positive-floor negative-floor both-negative truncated) ; => 3 -4 3 -3
