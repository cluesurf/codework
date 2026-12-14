(in-package "ACL2")
(include-book "centaur/fty/top" :dir :system)
(include-book "std/util/define" :dir :system)

;; Workaround: FTY defoption + guard checking require handling nil before
;; passing an optional string into any string-expecting function.
(fty::defoption maybe-string stringp)

(define find-city ((code stringp))
  :returns (city maybe-string-p)
  (if (equal code "BKY") "Berkeley" nil))

(define city-or-unknown ((code stringp))
  :returns (city stringp)
  (let ((found (find-city code)))
    (if found found "unknown")))

(defthm city-or-unknown-samples
  (and (equal (city-or-unknown "BKY") "Berkeley")
       (equal (city-or-unknown "ZZZ") "unknown")))
