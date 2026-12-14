-- Idris 2 is self-hosted (written in Idris 2) and bootstraps across stages:
--   stage-1 builds stage-2 from Idris 2 sources
--   stage-2 builds stage-3 from the same sources until stage-2 == stage-3
module SelfHostingCompiler

record StageArtifact where
  constructor MkStageArtifact
  stage : Nat
  digest : String

fixpointReached : StageArtifact -> StageArtifact -> Bool
fixpointReached stage2 stage3 = stage2.digest == stage3.digest

verifiedBootstrap : Bool
verifiedBootstrap =
  fixpointReached (MkStageArtifact 2 "sha256:9f86d0") (MkStageArtifact 3 "sha256:9f86d0")
