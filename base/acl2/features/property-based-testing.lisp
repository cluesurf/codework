(in-package "ACL2")
(include-book "acl2s/cgen/top" :dir :system :ttags :all)

;; Run 100 randomized property-based trials with automatic counterexample
;; shrinking using ACL2s Cgen.
(acl2s-defaults :set testing-enabled t)
(acl2s-defaults :set num-trials 100)

(test?
 (implies (integer-listp xs)
          (equal (reverse (reverse xs)) xs)))
