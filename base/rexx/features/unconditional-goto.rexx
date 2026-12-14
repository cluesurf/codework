/* SIGNAL transfers control unconditionally to a named label */
say process(1, 1)
say process(0, 1)
exit 0

process: procedure
  parse arg first_ok, second_ok
  status = "ok"
  if \first_ok then do
    status = "err1"
    signal cleanup
  end
  if \second_ok then do
    status = "err2"
    signal cleanup
  end
cleanup:
  return status || "+cleaned"
