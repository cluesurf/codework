# build.zap: lock with `zap deps lock` and verify via `zap build --locked`
pub struct Zap.Builder {
  pub fn manifest(_env :: Zap.Env) -> Zap.Manifest {
    %Zap.Manifest{
      name: "locked-demo",
      version: "0.1.0",
      kind: :bin,
      root: &Main.main/1,
      deps: [%Zap.Dep{name: "helper-lib", version: "^1.0"}]
    }
  }
}
