to-report make-adder [ step ]
  report [ x -> x + step ]
end

to-report demo-adder
  let add-five make-adder 5
  report (runresult add-five 7)
end
