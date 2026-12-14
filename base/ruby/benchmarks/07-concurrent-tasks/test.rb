require_relative 'code'

if ARGV.length < 3
  warn 'Usage: test.rb <base_url> <jobs_file> <concurrency>'
  exit 1
end

base_url = ARGV[0].sub(%r{/+\z}, '')
jobs_path = ARGV[1]
concurrency = [1, ARGV[2].to_i].max

jobs = []
File.readlines(jobs_path, encoding: 'UTF-8').each do |raw|
  line = raw.strip
  next if line.empty? || line.start_with?('#')

  parts = line.split
  jobs << [parts[0], parts[1].to_i] if parts.length >= 2
end

results = run_jobs(base_url, jobs, concurrency)

completed = 0
failed = 0
checksum = 0
lines = []

results.each do |job_id, status, detail|
  if status == 'ok'
    completed += 1
    checksum += detail
    lines << "#{job_id} ok #{detail}"
  elsif status == 'http_error'
    failed += 1
    lines << "#{job_id} http_error #{detail}"
  else
    failed += 1
    lines << "#{job_id} timeout"
  end
end

lines << "completed #{completed} failed #{failed} checksum #{checksum}"
$stdout.write("#{lines.join("\n")}\n")
