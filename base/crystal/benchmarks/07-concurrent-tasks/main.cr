require "http/client"
require "uri"

if ARGV.size < 3
  STDERR.puts "Usage: main.cr <base_url> <jobs_file> <concurrency>"
  exit 1
end

base_url = ARGV[0].rstrip('/')
jobs_path = ARGV[1]
concurrency = Math.max(1, ARGV[2].to_i)

uri = URI.parse(base_url)
base_path = uri.path.rstrip('/')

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
  client = HTTP::Client.new(uri)
  span = timeout_ms.milliseconds
  client.connect_timeout = span
  client.read_timeout = span
  client.write_timeout = span
  begin
    response = client.get("#{base_path}/job/#{percent_encode(job_id)}")
    if response.status_code != 200
      return {job_id, "http_error", response.status_code.to_i64}
    end

    {job_id, "ok", response.body.strip.to_i64}
  rescue IO::Error | ArgumentError
    {job_id, "timeout", 0_i64}
  ensure
    client.close
  end
end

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
