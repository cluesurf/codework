require 'net/http'
require 'uri'
require 'thread'

if ARGV.length < 3
  warn 'Usage: main.rb <base_url> <jobs_file> <concurrency>'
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

def run_job(base_url, job_id, timeout_ms)
  encoded = URI.encode_www_form_component(job_id)
  uri = URI.parse("#{base_url}/job/#{encoded}")
  timeout_sec = timeout_ms / 1000.0
  http = Net::HTTP.new(uri.host, uri.port, nil)
  http.use_ssl = (uri.scheme == 'https')
  http.open_timeout = timeout_sec
  http.read_timeout = timeout_sec
  http.max_retries = 0 if http.respond_to?(:max_retries=)

  request = Net::HTTP::Get.new(uri.request_uri)
  response = http.request(request)
  status = response.code.to_i
  return [job_id, 'http_error', status] if status != 200

  [job_id, 'ok', response.body.to_s.strip.to_i]
rescue Net::OpenTimeout, Net::ReadTimeout, Timeout::Error, Errno::ECONNREFUSED,
       Errno::ECONNRESET, Errno::ETIMEDOUT, IOError, SocketError, EOFError
  [job_id, 'timeout', 0]
end

results = Array.new(jobs.length)
unless jobs.empty?
  queue = Queue.new
  jobs.each_with_index { |job, idx| queue << [idx, job[0], job[1]] }

  worker_count = [concurrency, jobs.length].min
  threads = Array.new(worker_count) do
    Thread.new do
      loop do
        item =
          begin
            queue.pop(true)
          rescue ThreadError
            nil
          end
        break if item.nil?

        idx, job_id, timeout_ms = item
        results[idx] = run_job(base_url, job_id, timeout_ms)
      end
    end
  end
  threads.each(&:join)
end

results.sort_by! { |item| item[0] }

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
