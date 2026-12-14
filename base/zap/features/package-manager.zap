# build.zap: built-in package manifest (build with: zap build)
pub struct Zap.Builder {
  pub fn manifest(_env :: Zap.Env) -> Zap.Manifest {
    %Zap.Manifest{
      name: "hello-demo",
      version: "0.1.0",
      kind: :bin,
      root: &HelloDemo.main/1,
      paths: ["lib/**/*.zap"],
      deps: []
    }
  }
}
