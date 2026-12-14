# Compile with: nim c --threads:on channels.nim
import std/typedthreads

var channel: Channel[int]

proc producer(value: int) {.thread.} =
  channel.send(value)

channel.open()
var worker: Thread[int]
createThread(worker, producer, 21)
let received = channel.recv()
joinThread(worker)
channel.close()

echo received * 2
