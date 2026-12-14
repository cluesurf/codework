to-report inspect-booleans
  let is-ready true
  let has-error false
  let can-run is-ready and (not has-error)
  let blocked (not is-ready) or has-error
  let int-is-bool is-boolean? 1
  report (list can-run blocked int-is-bool)
end
