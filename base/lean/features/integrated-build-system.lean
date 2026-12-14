-- lakefile.toml:
--   name = "greet-cli"
--   [[lean_exe]]
--   name = "greet-cli"
--   root = "GreetCli"
-- Build and run with Lake:
--   lake build greet-cli && .lake/build/bin/greet-cli
def main : IO Unit :=
  IO.println "greet-cli ready"
