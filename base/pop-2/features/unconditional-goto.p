comment Jump directly to a shared cleanup label on failure;
function process ok1 ok2;
  vars status cleaned;
  'started' -> status;
  false -> cleaned;
  if not(ok1) then 'failed-1' -> status; goto cleanup close;
  if not(ok2) then 'failed-2' -> status; goto cleanup close;
  'ok' -> status;
cleanup:
  true -> cleaned;
  [% status, cleaned %]
end;

process(true, false) =>
