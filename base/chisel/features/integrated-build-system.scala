// build.sbt manifest for a Chisel hardware generator target greet-cli
ThisBuild / scalaVersion := "2.13.14"

lazy val greetCli = (project in file("."))
  .settings(
    name := "greet-cli",
    libraryDependencies += "org.chipsalliance" %% "chisel" % "6.5.0",
    addCompilerPlugin("org.chipsalliance" % "chisel-plugin" % "6.5.0" cross CrossVersion.full)
  )
// Build and run with: sbt "runMain GreetCli"
