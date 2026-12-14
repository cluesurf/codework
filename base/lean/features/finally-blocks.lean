def runWithCleanup (shouldFail : Bool) (log : IO.Ref (Array String)) : IO Unit := do
  log.modify (·.push "open")
  try
    if shouldFail then
      throw (IO.userError "operation failed")
  finally
    log.modify (·.push "closed")

def demoCleanup : IO (Array String) := do
  let log ← IO.mkRef #[]
  try
    runWithCleanup true log
  catch _ =>
    pure ()
  log.get
