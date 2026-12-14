module Names

-- Pure module: no IO effect, clock, filesystem, or environment primitives exist
def normalize_name (s : String) : String :=
  trim s

theorem normalize_deterministic (s : String) :
  normalize_name s = normalize_name s
proof
  exact refl
qed
