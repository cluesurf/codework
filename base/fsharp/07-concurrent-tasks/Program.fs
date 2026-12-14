open System
open System.Globalization
open System.IO
open System.Net.Http
open System.Text
open System.Threading
open System.Threading.Tasks

[<Struct>]
type JobInput = { Id: string; TimeoutMs: int64 }

[<Struct>]
type JobResult =
    { Id: string
      Kind: string
      Value: int64
      Status: int }

let runJobAsync (client: HttpClient) (sem: SemaphoreSlim) (baseUrl: string) (job: JobInput) : Task<JobResult> =
    task {
        do! sem.WaitAsync()
        try
            let url = sprintf "%s/job/%s" baseUrl (Uri.EscapeDataString(job.Id))
            use cts = new CancellationTokenSource(TimeSpan.FromMilliseconds(float (max 1L job.TimeoutMs)))
            try
                let! response = client.GetAsync(url, cts.Token)
                use _resp = response
                let status = int response.StatusCode
                if status <> 200 then
                    return { Id = job.Id; Kind = "http_error"; Value = 0L; Status = status }
                else
                    let! body = response.Content.ReadAsStringAsync(cts.Token)
                    let value = Int64.Parse(body.Trim(), CultureInfo.InvariantCulture)
                    return { Id = job.Id; Kind = "ok"; Value = value; Status = 200 }
            with _ ->
                do! Task.Delay(5)
                return { Id = job.Id; Kind = "timeout"; Value = 0L; Status = 0 }
        finally
            sem.Release() |> ignore
    }

[<EntryPoint>]
let main argv =
    if argv.Length < 3 then
        Console.Error.WriteLine("Usage: program <base_url> <jobs_file> <concurrency>")
        1
    else
        let baseUrl = argv.[0].TrimEnd('/')
        let jobsPath = argv.[1]
        let concurrency = max 1 (Int32.Parse(argv.[2], CultureInfo.InvariantCulture))

        let jobs = ResizeArray<JobInput>()
        for raw in File.ReadAllLines(jobsPath, Encoding.UTF8) do
            let line = raw.Trim()
            if line.Length > 0 && line.[0] <> '#' then
                let parts = line.Split((null: char[]), StringSplitOptions.RemoveEmptyEntries)
                if parts.Length >= 2 then
                    match Int64.TryParse(parts.[1], NumberStyles.Integer, CultureInfo.InvariantCulture) with
                    | true, timeoutMs -> jobs.Add({ Id = parts.[0]; TimeoutMs = timeoutMs })
                    | false, _ -> ()

        let workerCount = min concurrency (max 1 jobs.Count)
        use client = new HttpClient(Timeout = Timeout.InfiniteTimeSpan)
        use sem = new SemaphoreSlim(workerCount, workerCount)

        let tasks = Array.init jobs.Count (fun i -> runJobAsync client sem baseUrl jobs.[i])
        let results = Task.WhenAll(tasks).GetAwaiter().GetResult()
        Array.Sort(results, Comparison(fun a b -> String.CompareOrdinal(a.Id, b.Id)))

        let mutable okCount = 0
        let mutable failCount = 0
        let mutable checksum = 0L
        let sb = StringBuilder()

        for res in results do
            match res.Kind with
            | "ok" ->
                okCount <- okCount + 1
                checksum <- checksum + res.Value
                sb.Append(res.Id).Append(" ok ").Append(res.Value).Append('\n') |> ignore
            | "http_error" ->
                failCount <- failCount + 1
                sb.Append(res.Id).Append(" http_error ").Append(res.Status).Append('\n') |> ignore
            | _ ->
                failCount <- failCount + 1
                sb.Append(res.Id).Append(" timeout\n") |> ignore

        sb.Append("completed ").Append(okCount)
          .Append(" failed ").Append(failCount)
          .Append(" checksum ").Append(checksum) |> ignore
        Console.WriteLine(sb.ToString())
        0
