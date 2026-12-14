-- `lake-manifest.json` pins exact Git revisions and hashes for dependencies such as `helper-lib`.
-- Rebuild reproducibly without mutating the lockfile via:
--   lake build --locked
def helperVersion : String := "1.0.0"

def main : IO Unit :=
  IO.println s!"locked helper-lib {helperVersion}"
