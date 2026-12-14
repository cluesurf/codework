/* IF / THEN / ELSE IF / ELSE executes one matching statement block */
log = .array~new
call record_sign 4, log
call record_sign 0, log
call record_sign -9, log
do entry over log
  say entry
end
exit 0

::routine record_sign
  use strict arg value, log
  if value > 0 then do
    log~append("pos")
  end
  else if value = 0 then do
    log~append("zero")
  end
  else do
    log~append("neg")
  end
  return
