module Test

open System
open System.Globalization
open System.IO
open System.Text

[<EntryPoint>]
let main argv =
    if argv.Length < 3 then
        Console.Error.WriteLine("Usage: program <base_url> <jobs_file> <concurrency>")
        1
    else
        let baseUrl = argv.[0].TrimEnd('/')
        let jobsPath = argv.[1]
        let concurrency = max 1 (Int32.Parse(argv.[2], CultureInfo.InvariantCulture))

        let jobs = ResizeArray<Code.JobInput>()
        for raw in File.ReadAllLines(jobsPath, Encoding.UTF8) do
            let line = raw.Trim()
            if line.Length > 0 && line.[0] <> '#' then
                let parts = line.Split((null: char[]), StringSplitOptions.RemoveEmptyEntries)
                if parts.Length >= 2 then
                    match Int64.TryParse(parts.[1], NumberStyles.Integer, CultureInfo.InvariantCulture) with
                    | true, timeoutMs -> jobs.Add({ Id = parts.[0]; TimeoutMs = timeoutMs })
                    | false, _ -> ()

        Console.WriteLine(Code.runConcurrentJobs baseUrl jobs concurrency)
        0
