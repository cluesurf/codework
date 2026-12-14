re 0.1 compact
// Authored from upstream Revia documentation awaiting maintainer execution verification.
// Capability-scoped bounded-concurrency HTTP job runner.

unit @concurrent_tasks

type @JobRequest = record {
  id: text.utf8,
  timeout_ms: int
}

type @JobOutcome = record {
  id: text.utf8,
  status: text.utf8,
  detail: int
}

fn @run_single_job(%http: net.http@0.1.0, %base_url: text.utf8, %job: @JobRequest) -> @JobOutcome {
  %endpoint = text.format("{}/job/{}", %base_url, text.url_encode(%job.id))
  %response = %http.get(url: %endpoint, timeout_ms: %job.timeout_ms)
  return match %response {
    err(_) => @JobOutcome { id: %job.id, status: "timeout", detail: 0 }
    ok(%res) => {
      if %res.status != 200 {
        @JobOutcome { id: %job.id, status: "http_error", detail: %res.status }
      } else {
        match int.parse(text.trim(%res.body)) {
          ok(%val) => @JobOutcome { id: %job.id, status: "ok", detail: %val }
          err(_) => @JobOutcome { id: %job.id, status: "timeout", detail: 0 }
        }
      }
    }
  }
}

fn @run_jobs(
  %http: net.http@0.1.0,
  %base_url: text.utf8,
  %jobs: list<@JobRequest>,
  %concurrency: int
) -> list<@JobOutcome> {
  %outcomes = concurrent.map_bounded(
    items: %jobs,
    limit: %concurrency,
    worker: fn(%job: @JobRequest) -> @JobOutcome {
      return @run_single_job(%http, %base_url, %job)
    }
  )

  // Deterministic insertion sort by job id ASCII ascending.
  %count = list.length(%outcomes)
  %i = 1
  loop while %i < %count {
    %key = list.get(%outcomes, %i)
    %j = %i
    loop while %j > 0 && text.compare_ascii(list.get(%outcomes, %j - 1).id, %key.id) > 0 {
      %outcomes = list.set(%outcomes, %j, list.get(%outcomes, %j - 1))
      %j = %j - 1
    }
    %outcomes = list.set(%outcomes, %j, %key)
    %i = %i + 1
  }

  return %outcomes
}
