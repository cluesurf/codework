to-report dynamic-slot-demo
  let slot 10
  let numeric-sum slot + 5
  set slot "ten"
  let text-length length slot
  report (list numeric-sum text-length)
end
