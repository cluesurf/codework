; NetLogo lists are immutable values managed safely with no raw pointers.
to-report slice-then-append
  let nums [10 20 30]
  let slice-sum sum sublist nums 0 3
  set nums lput slice-sum nums
  report (list slice-sum nums)
end
