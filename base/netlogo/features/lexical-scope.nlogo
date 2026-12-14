to-report make-add-base
  let base 10
  report [ x -> x + base ]
end

to-report call-with-local-base
  let add-base make-add-base
  let base 100
  report (runresult add-base 5)
end
