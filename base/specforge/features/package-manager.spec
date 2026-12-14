spec "hello-demo" {
  version "0.1.0"
}

use "@specforge/software"

behavior greet_demo "Minimal package target verified by specforge analyze" {
  status   verified
  contract "Resolves @specforge/software extension and compiles graph"

  verify unit "hello-demo graph builds cleanly"
}
