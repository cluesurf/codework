using System.Globalization;
using System.Text;

if (args.Length < 3)
{
    Console.Error.WriteLine("Usage: program <base_url> <jobs_file> <concurrency>");
    return 1;
}

string baseUrl = args[0].TrimEnd('/');
string jobsPath = args[1];
int concurrency = Math.Max(1, int.Parse(args[2], CultureInfo.InvariantCulture));

var jobs = new List<JobInput>();
foreach (string raw in File.ReadAllLines(jobsPath, Encoding.UTF8))
{
    string line = raw.Trim();
    if (line.Length == 0 || line[0] == '#') continue;
    string[] parts = line.Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries);
    if (parts.Length >= 2 && long.TryParse(parts[1], CultureInfo.InvariantCulture, out long timeoutMs))
    {
        jobs.Add(new JobInput(parts[0], timeoutMs));
    }
}

int workerCount = Math.Min(concurrency, Math.Max(1, jobs.Count));
using var client = new HttpClient { Timeout = Timeout.InfiniteTimeSpan };
using var sem = new SemaphoreSlim(workerCount, workerCount);

async Task<JobResult> RunJobAsync(JobInput job)
{
    await sem.WaitAsync();
    try
    {
        string url = $"{baseUrl}/job/{Uri.EscapeDataString(job.Id)}";
        using var cts = new CancellationTokenSource(TimeSpan.FromMilliseconds(Math.Max(1L, job.TimeoutMs)));
        try
        {
            using HttpResponseMessage response = await client.GetAsync(url, cts.Token);
            int status = (int)response.StatusCode;
            if (status != 200)
            {
                return new JobResult(job.Id, "http_error", 0, status);
            }
            string body = await response.Content.ReadAsStringAsync(cts.Token);
            long value = long.Parse(body.Trim(), CultureInfo.InvariantCulture);
            return new JobResult(job.Id, "ok", value, 200);
        }
        catch
        {
            await Task.Delay(5);
            return new JobResult(job.Id, "timeout", 0, 0);
        }
    }
    finally
    {
        sem.Release();
    }
}

var tasks = new Task<JobResult>[jobs.Count];
for (int i = 0; i < jobs.Count; i++)
{
    tasks[i] = RunJobAsync(jobs[i]);
}

JobResult[] results = await Task.WhenAll(tasks);
Array.Sort(results, (a, b) => string.CompareOrdinal(a.Id, b.Id));

int okCount = 0;
int failCount = 0;
long checksum = 0;
var sb = new StringBuilder();

foreach (JobResult res in results)
{
    if (res.Kind == "ok")
    {
        okCount++;
        checksum += res.Value;
        sb.Append(res.Id).Append(" ok ").Append(res.Value).Append('\n');
    }
    else if (res.Kind == "http_error")
    {
        failCount++;
        sb.Append(res.Id).Append(" http_error ").Append(res.Status).Append('\n');
    }
    else
    {
        failCount++;
        sb.Append(res.Id).Append(" timeout\n");
    }
}

sb.Append("completed ").Append(okCount)
  .Append(" failed ").Append(failCount)
  .Append(" checksum ").Append(checksum);
Console.WriteLine(sb.ToString());
return 0;

readonly record struct JobInput(string Id, long TimeoutMs);
readonly record struct JobResult(string Id, string Kind, long Value, int Status);
