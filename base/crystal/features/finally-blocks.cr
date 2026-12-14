def run_with_cleanup(should_fail : Bool, log : Array(String)) : Nil
  begin
    log << "open"
    raise RuntimeError.new("boom") if should_fail
  ensure
    log << "closed"
  end
end

ok_log = [] of String
run_with_cleanup(false, ok_log)
puts ok_log.inspect

err_log = [] of String
begin
  run_with_cleanup(true, err_log)
rescue RuntimeError
  puts err_log.inspect
end
