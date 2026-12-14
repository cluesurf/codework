-- lakefile.toml:
--   name = "hello-demo"
--   defaultTargets = ["hello-demo"]
--   [[lean_exe]]
--   name = "hello-demo"
--   root = "Main"
-- Build with Lake (Lean's built-in package manager):
--   lake build
def main : IO Unit :=
  IO.println "hello-demo ready"
