import ballerina/http;
import ballerina/lang.array;

public type JobSpec record {|
    string jobId;
    int timeoutMilliseconds;
|};

public type JobResult record {|
    string jobId;
    string outcome;
    boolean ok;
    int value;
|};

function runSingleJob(string baseUrl, JobSpec job) returns JobResult {
    decimal timeoutSeconds = (<decimal>job.timeoutMilliseconds) / 1000d;
    http:Client|error clientResult = new (baseUrl, {timeout: timeoutSeconds});
    if clientResult is error {
        return {jobId: job.jobId, outcome: "timeout", ok: false, value: 0};
    }
    http:Response|error responseResult = clientResult->get(string `/job/${job.jobId}`);
    if responseResult is error {
        return {jobId: job.jobId, outcome: "timeout", ok: false, value: 0};
    }
    if responseResult.statusCode != 200 {
        return {
            jobId: job.jobId,
            outcome: string `http_error ${responseResult.statusCode}`,
            ok: false,
            value: 0
        };
    }
    string|error payload = responseResult.getTextPayload();
    if payload is error {
        return {jobId: job.jobId, outcome: "timeout", ok: false, value: 0};
    }
    int|error parsed = int:fromString(payload.trim());
    if parsed is error {
        return {jobId: job.jobId, outcome: "http_error 500", ok: false, value: 0};
    }
    return {jobId: job.jobId, outcome: string `ok ${parsed}`, ok: true, value: parsed};
}

public function runConcurrentJobs(string baseUrl, JobSpec[] jobs, int concurrency) returns JobResult[] {
    int limit = concurrency < 1 ? 1 : concurrency;
    JobResult[] results = [];
    int cursor = 0;

    while cursor < jobs.length() {
        future<JobResult>[] batch = [];
        int count = 0;
        while count < limit && cursor < jobs.length() {
            JobSpec job = jobs[cursor];
            future<JobResult> handle = start runSingleJob(baseUrl, job);
            batch.push(handle);
            cursor += 1;
            count += 1;
        }
        foreach future<JobResult> handle in batch {
            JobResult|error settled = wait handle;
            if settled is JobResult {
                results.push(settled);
            }
        }
    }

    return results.sort(array:ASCENDING, isolated function(JobResult entry) returns string {
        return entry.jobId;
    });
}
