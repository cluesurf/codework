require "./code"

if ARGV.size < 3
  STDERR.puts "Usage: test.cr <base_url> <jobs_file> <concurrency>"
  exit 1
end

base_url = ARGV[0].rstrip('/')
jobs_path = ARGV[1]
concurrency = Math.max(1, ARGV[2].to_i)

jobs = [] of Tuple(String, Int64)
File.each_line(jobs_path) do |raw|
  line = raw.strip
  next if line.empty? || line.starts_with?('#')

  parts = line.split
  if parts.size >= 2
    begin
      jobs << {parts[0], parts[1].to_i64}
    rescue ArgumentError
    end
  end
end

results = run_all_jobs(base_url, jobs, concurrency)

completed = 0_i64
failed = 0_i64
checksum = 0_i64

output = String.build do |io|
  results.each do |job_id, status, detail|
    if status == "ok"
      completed += 1
      checksum += detail
      io << job_id << " ok " << detail << '\n'
    elsif status == "http_error"
      failed += 1
      io << job_id << " http_error " << detail << '\n'
    else
      failed += 1
      io << job_id << " timeout\n"
    end
  end
  io << "completed " << completed << " failed " << failed << " checksum " << checksum << '\n'
end

STDOUT.print(output)
