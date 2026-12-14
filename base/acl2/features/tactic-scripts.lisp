(in-package "ACL2")

;; :instructions invokes ACL2's interactive proof-builder tactic script.
(defthm add-zero
  (implies (natp n)
           (equal (+ n 0) n))
  :instructions (:promote :rewrite :prove))
