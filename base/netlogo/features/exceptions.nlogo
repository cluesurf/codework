to-report parse-positive [ text ]
  let value read-from-string text
  if value <= 0 [ error "input must be positive" ]
  report value
end

to-report safe-parse [ text ]
  let result 0
  carefully [ set result parse-positive text ] [ set result 0 ]
  report result
end
