(in-package "ACL2")
(include-book "std/util/define" :dir :system)

;; Workaround: std/util/define + guard verification statically enforces
;; integer input and return types at certification time.
(define line-total ((unit-price integerp)
                    (quantity integerp))
  :returns (total integerp)
  (* unit-price quantity))

(defthm line-total-sample
  (equal (line-total 15 3) 45))
