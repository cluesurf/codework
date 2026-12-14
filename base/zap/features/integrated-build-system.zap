# build.zap: native build pipeline (build with: zap build)
pub struct Zap.Builder {
  pub fn manifest(_env :: Zap.Env) -> Zap.Manifest {
    %Zap.Manifest{
      name: "greet-cli",
      version: "0.1.0",
      kind: :bin,
      root: &GreetCli.main/1,
      paths: ["lib/**/*.zap"],
      pipeline: %Zap.Build.Pipeline{
        steps: [%Zap.Build.Step{compile: %Zap.Build.Compile{}}]
      }
    }
  }
}
