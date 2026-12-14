require 'net/http'
require 'uri'
require 'thread'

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

def run_jobs(base_url, jobs, concurrency)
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
  results
end
