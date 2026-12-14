// Scala 3 (dotty) is written in Scala 3 and bootstraps itself:
// Stage 1 compiles compiler sources -> Stage 2 scalac
// Stage 2 compiles compiler sources -> Stage 3 scalac (identical bytecode)
// sbt scala3-bootstrapped/compile
case class StageResult(stage: Int, digest: String)

def reachesFixpoint(stage2: StageResult, stage3: StageResult): Boolean =
  stage2.digest == stage3.digest

@main def run(): Unit =
  val stage2 = StageResult(2, "sha256:9f86d081")
  val stage3 = StageResult(3, "sha256:9f86d081")
  println(reachesFixpoint(stage2, stage3))
