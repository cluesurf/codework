// Traceability verification events and trace obligations for state-machine-invariant

event mutual_exclusion_verified "Inductive safety proof and trace checks discharged" {
  payload protocol_state
  proves  [lock_ownership_inductive, mutual_exclusion_safety]
}

behavior verify_protocol_trace "Check adversarial interleaving trace [RequestOne, RequestTwo, EnterOne, EnterTwo, LeaveOne, EnterTwo, LeaveTwo]" {
  status   verified
  contract "Every intermediate state along the interleaved trace preserves lock_ownership_inductive and mutual_exclusion_safety"
  types    [protocol_state, protocol_action]
  enforces [lock_ownership_inductive, mutual_exclusion_safety]

  verify unit "concurrent EnterTwo attempt is blocked while First is in critical section"
  verify unit "Second enters cleanly after First leaves"
}
