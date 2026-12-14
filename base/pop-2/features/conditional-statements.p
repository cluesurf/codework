comment Append sign classification to a log list via conditional branches;
function record_sign n log;
  if n > 0 then
    log <> ['pos']
  elseif n = 0 then
    log <> ['zero']
  else
    log <> ['neg']
  close
end;

record_sign(-5, []) =>
