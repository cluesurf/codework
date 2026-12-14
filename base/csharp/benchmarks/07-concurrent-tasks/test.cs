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

Console.WriteLine(await Code.RunConcurrentJobsAsync(baseUrl, jobs, concurrency));
return 0;
