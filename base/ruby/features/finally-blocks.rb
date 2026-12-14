def run_with_cleanup(should_fail, log)
  log << "open"
  raise "boom" if should_fail
ensure
  log << "closed"
end

ok_log = []
run_with_cleanup(false, ok_log)
p ok_log

error_log = []
begin
  run_with_cleanup(true, error_log)
rescue RuntimeError
  p error_log
end
