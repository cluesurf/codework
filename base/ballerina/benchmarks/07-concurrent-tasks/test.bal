import ballerina/io;
import ballerina/lang.regexp;

public function main(string... arguments) returns error? {
    if arguments.length() < 3 {
        return error("usage: <base_url> <jobs_file> <concurrency>");
    }
    string baseUrl = arguments[0];
    string[] lines = check io:fileReadLines(arguments[1]);
    int concurrency = check int:fromString(arguments[2]);

    JobSpec[] jobs = [];
    foreach string rawLine in lines {
        string trimmed = rawLine.trim();
        if trimmed.length() == 0 || trimmed.startsWith("#") {
            continue;
        }
        string[] parts = re `\s+`.split(trimmed);
        jobs.push({
            jobId: parts[0],
            timeoutMilliseconds: check int:fromString(parts[1])
        });
    }

    JobResult[] results = runConcurrentJobs(baseUrl, jobs, concurrency);
    int completedCount = 0;
    int failedCount = 0;
    int checksum = 0;
    foreach JobResult entry in results {
        io:println(string `${entry.jobId} ${entry.outcome}`);
        if entry.ok {
            completedCount += 1;
            checksum += entry.value;
        } else {
            failedCount += 1;
        }
    }
    io:println(string `completed ${completedCount} failed ${failedCount} checksum ${checksum}`);
}
