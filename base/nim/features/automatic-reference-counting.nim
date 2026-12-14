# Compile with: nim c --mm:arc automatic_reference_counting.nim
var log: seq[string] = @[]

type
  TrackedBufferObj = object
    label: string
  TrackedBuffer = ref TrackedBufferObj

proc `=destroy`(buf: TrackedBufferObj) =
  if buf.label.len > 0:
    log.add("deinit:" & buf.label)
  `=destroy`(buf.label)

proc demo() =
  var first = TrackedBuffer(label: "alpha")
  var second = first
  first = nil
  echo log
  second = nil
  echo log

demo()
