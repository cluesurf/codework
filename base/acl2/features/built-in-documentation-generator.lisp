(in-package "ACL2")
(include-book "xdoc/top" :dir :system)
(include-book "std/util/define" :dir :system)

(define add-tax ((price rationalp) (rate rationalp))
  :short "Return price increased by the given fractional tax rate."
  :long "<p>Computes @('price + price * rate') using exact rationals.</p>"
  :returns (total rationalp)
  (+ price (* price rate)))

;; Generate browsable HTML reference docs via ACL2's XDOC generator:
;;   (xdoc::save "./doc" :redef-okp t)
(defthm add-tax-sample
  (equal (add-tax 100 1/10) 110))
