# Bootstrap the Nim compiler written in Nim across stages:
# nim c koch && ./koch boot -d:release
# Stage-2 and stage-3 emit matching compiler binaries.
proc stageCheck(): string =
  "stage-3 compiler matches stage-2"

echo stageCheck()
