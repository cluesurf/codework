module demo.FinallyBlocks

function runWithCleanup = |shouldFail, log| {
  try {
    log: add("open")
    if shouldFail {
      raise("failure")
    }
  } finally {
    log: add("closed")
  }
}

function main = |args| {
  let log = list[]
  try { runWithCleanup(true, log) } catch (e) {}
  println(log)
}
