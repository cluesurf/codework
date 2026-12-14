globals [ probe-count ]

to-report safe-divides [ divisor dividend ]
  report divisor != 0 and (dividend mod divisor = 0)
end

to-report probe-side-effect
  set probe-count probe-count + 1
  report true
end

to-report demo-short-circuit
  set probe-count 0
  let a safe-divides 0 10
  let b true or probe-side-effect
  report (list a b probe-count)
end
