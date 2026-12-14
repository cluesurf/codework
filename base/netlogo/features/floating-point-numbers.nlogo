to-report circle-area [ radius ]
  report 3.141592653589793 * radius * radius
end

to-report inspect-floats
  let area circle-area 2.5
  let div-zero-trapped false
  carefully [ let x 1.0 / 0.0 ] [ set div-zero-trapped true ]
  report (list area div-zero-trapped)
end
