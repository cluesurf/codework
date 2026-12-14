inductive Status where
  | pending
  | ready
  | failed

def describe : Status → String
  | .pending => "pending"
  | .ready => "ready"
  | .failed => "failed"

def statusLabel : String :=
  describe .ready
