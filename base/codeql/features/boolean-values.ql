predicate isReady() { any() }
predicate hasError() { none() }

from boolean ok, boolean failed
where
  (if isReady() and not hasError() then ok = true else ok = false) and
  (if not isReady() or hasError() then failed = true else failed = false)
select ok, failed
