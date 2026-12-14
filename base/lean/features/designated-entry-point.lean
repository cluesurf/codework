-- Standalone executables begin at the designated `main` entry point.
def statusMessage : String :=
  "ready"

def main : IO UInt32 := do
  IO.println statusMessage
  return 0
