// Compile the greetCli pod using Fantom's built-in build engine: fan build.fan
using build

class Build : BuildPod {
  new make() {
    podName = "greetCli"
    summary = "Command-line greeting executable pod"
    version = Version("1.0.0")
    depends = ["sys 1.0"]
    srcDirs = [`fan/`]
    docApi = true
  }
}
