def fetch_with_retry(fail_once)
  attempts = 0
  begin
    raise "transient failure" if fail_once && attempts == 0
    attempts
  rescue RuntimeError
    attempts += 1
    retry
  end
end

puts fetch_with_retry(true)
puts fetch_with_retry(false)
