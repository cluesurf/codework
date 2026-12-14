require "http/client"
require "uri"

def percent_encode(input : String) : String
  String.build(input.bytesize) do |io|
    input.each_byte do |b|
      if (b >= 65_u8 && b <= 90_u8) ||
         (b >= 97_u8 && b <= 122_u8) ||
         (b >= 48_u8 && b <= 57_u8) ||
         b == 45_u8 || b == 95_u8 || b == 46_u8 || b == 126_u8
        io.write_byte(b)
      else
        io << '%'
        io << sprintf("%02X", b)
      end
    end
  end
end

def run_job(uri : URI, base_path : String, job_id : String, timeout_ms : Int64) : Tuple(String, String, Int64)
  return {job_id, "timeout", 0_i64} if timeout_ms <= 0

  client : HTTP::Client? = nil
  begin
    c = HTTP::Client.new(uri)
    client = c
    span = timeout_ms.milliseconds
    c.connect_timeout = span
    c.read_timeout = span
    c.write_timeout = span
    response = c.get("#{base_path}/job/#{percent_encode(job_id)}")
    if response.status_code != 200
      return {job_id, "http_error", response.status_code.to_i64}
    end

    {job_id, "ok", response.body.strip.to_i64}
  rescue IO::Error | ArgumentError
    {job_id, "timeout", 0_i64}
  ensure
    client.try(&.close)
  end
end

def run_all_jobs(base_url : String, jobs : Array(Tuple(String, Int64)), concurrency : Int32) : Array(Tuple(String, String, Int64))
  uri = URI.parse(base_url.rstrip('/'))
  base_path = uri.path.rstrip('/')
  results = Array(Tuple(String, String, Int64)).new(jobs.size, {"", "timeout", 0_i64})

  unless jobs.empty?
    job_channel = Channel(Tuple(Int32, String, Int64)).new(jobs.size)
    jobs.each_with_index do |job, idx|
      job_channel.send({idx, job[0], job[1]})
    end
    job_channel.close

    worker_count = Math.min(concurrency, jobs.size)
    done_channel = Channel(Nil).new(worker_count)

    worker_count.times do
      spawn do
        begin
          loop do
            item = job_channel.receive?
            break if item.nil?

            idx, job_id, timeout_ms = item
            results[idx] = run_job(uri, base_path, job_id, timeout_ms)
          end
        ensure
          done_channel.send(nil)
        end
      end
    end

    worker_count.times { done_channel.receive }
  end

  results.sort! { |a, b| a[0] <=> b[0] }
  results
end
