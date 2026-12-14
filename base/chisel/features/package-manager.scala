// build.sbt project manifest resolved by sbt/Coursier package manager
ThisBuild / scalaVersion := "2.13.14"

lazy val helloDemo = (project in file("."))
  .settings(
    name := "hello-demo",
    version := "0.1.0",
    libraryDependencies += "org.chipsalliance" %% "chisel" % "6.5.0"
  )
// Fetch dependencies and build with: sbt compile
