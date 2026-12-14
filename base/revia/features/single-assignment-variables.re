re 0.1 compact
unit @single_assign

fn @verify_answer() -> bool {
  // Each local %name is bound once in the canonical SSA graph.
  %answer = 42
  %consistent = match %answer {
    42 => true
    _ => false
  }
  // Rebinding %answer = 99 in single-assignment mode is rejected.
  return %consistent
}
