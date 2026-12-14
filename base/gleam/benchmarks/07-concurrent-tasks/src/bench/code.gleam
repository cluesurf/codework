import gleam/bit_array
import gleam/int
import gleam/list
import gleam/string

type Charlist
type ErlangTerm
type Node
type RequestId
type RequestCollection

type HttpMethod {
  Get
}

type HttpOption {
  Timeout(Int)
  ConnectTimeout(Int)
}

type BodyFormatValue {
  Binary
}

type RequestOption {
  BodyFormat(BodyFormatValue)
  Sync(Bool)
}

type HttpClientOption {
  MaxSessions(Int)
  MaxKeepAliveLength(Int)
  MaxPipelineLength(Int)
}

type JobInput {
  JobInput(id: String, timeout_ms: Int)
}

pub type JobOutcome {
  JobOk(Int)
  JobHttpError(Int)
  JobTimeout
}

pub type JobResult {
  JobResult(id: String, outcome: JobOutcome)
}

@external(erlang, "erlang", "binary_to_list")
fn string_to_charlist(text: String) -> Charlist

@external(erlang, "inets", "start")
fn start_inets() -> ErlangTerm

@external(erlang, "httpc", "set_options")
fn set_httpc_options(options: List(HttpClientOption)) -> ErlangTerm

@external(erlang, "httpc", "request")
fn httpc_request(
  method: HttpMethod,
  request: #(Charlist, List(#(Charlist, Charlist))),
  http_options: List(HttpOption),
  options: List(RequestOption),
) -> Result(
  #(#(ErlangTerm, Int, ErlangTerm), ErlangTerm, BitArray),
  ErlangTerm,
)

@external(erlang, "erlang", "node")
fn local_node() -> Node

@external(erlang, "erpc", "reqids_new")
fn reqids_new() -> RequestCollection

@external(erlang, "erpc", "send_request")
fn erpc_send(node: Node, fun: fn() -> a) -> RequestId

@external(erlang, "erpc", "reqids_add")
fn reqids_add(
  id: RequestId,
  label: l,
  collection: RequestCollection,
) -> RequestCollection

@external(erlang, "erpc", "receive_response")
fn erpc_receive_one(
  collection: RequestCollection,
  timeout_ms: Int,
  delete: Bool,
) -> #(a, l, RequestCollection)

fn strip_trailing_slash(url: String) -> String {
  case string.ends_with(url, "/") {
    True -> strip_trailing_slash(string.drop_end(url, 1))
    False -> url
  }
}

fn split_fields(line: String) -> List(String) {
  line
  |> string.replace("\t", " ")
  |> string.split(" ")
  |> list.filter(fn(part) { !string.is_empty(part) })
}

fn parse_jobs(text: String) -> List(JobInput) {
  string.split(text, "\n")
  |> list.fold([], fn(acc, raw) {
    let line = string.trim(raw)
    case string.is_empty(line) || string.starts_with(line, "#") {
      True -> acc
      False ->
        case split_fields(line) {
          [id, timeout_raw, ..] ->
            case int.parse(timeout_raw) {
              Ok(timeout_ms) -> [JobInput(id, timeout_ms), ..acc]
              Error(_) -> acc
            }
          _ -> acc
        }
    }
  })
  |> list.reverse
}

fn run_job(base_url: String, job: JobInput) -> JobResult {
  let url = base_url <> "/job/" <> job.id
  let headers = [#(string_to_charlist("connection"), string_to_charlist("close"))]
  let http_options = [Timeout(job.timeout_ms), ConnectTimeout(job.timeout_ms)]
  let request_options = [BodyFormat(Binary), Sync(True)]

  case
    httpc_request(
      Get,
      #(string_to_charlist(url), headers),
      http_options,
      request_options,
    )
  {
    Ok(#(#(_, status, _), _, body)) ->
      case status == 200 {
        False -> JobResult(job.id, JobHttpError(status))
        True ->
          case bit_array.to_string(body) {
            Ok(body_text) ->
              case int.parse(string.trim(body_text)) {
                Ok(value) -> JobResult(job.id, JobOk(value))
                Error(_) -> JobResult(job.id, JobTimeout)
              }
            Error(_) -> JobResult(job.id, JobTimeout)
          }
      }
    Error(_) -> JobResult(job.id, JobTimeout)
  }
}

fn fill_workers(
  node: Node,
  base_url: String,
  limit: Int,
  in_flight: Int,
  collection: RequestCollection,
  pending: List(JobInput),
) -> #(Int, RequestCollection, List(JobInput)) {
  case in_flight >= limit {
    True -> #(in_flight, collection, pending)
    False ->
      case pending {
        [] -> #(in_flight, collection, [])
        [job, ..rest] -> {
          let req_id = erpc_send(node, fn() { run_job(base_url, job) })
          let next_collection = reqids_add(req_id, job.id, collection)
          fill_workers(
            node,
            base_url,
            limit,
            in_flight + 1,
            next_collection,
            rest,
          )
        }
      }
  }
}

fn run_pool(
  node: Node,
  base_url: String,
  limit: Int,
  in_flight: Int,
  collection: RequestCollection,
  pending: List(JobInput),
  done: List(JobResult),
) -> List(JobResult) {
  let #(active, next_collection, next_pending) =
    fill_workers(node, base_url, limit, in_flight, collection, pending)
  case active <= 0 {
    True -> done
    False -> {
      let #(job_result, _label, reduced_collection) =
        erpc_receive_one(next_collection, 60_000, True)
      run_pool(
        node,
        base_url,
        limit,
        active - 1,
        reduced_collection,
        next_pending,
        [job_result, ..done],
      )
    }
  }
}

pub fn run_tasks(
  raw_base_url: String,
  text: String,
  concurrency: Int,
) -> List(JobResult) {
  let base_url = strip_trailing_slash(raw_base_url)
  let jobs = parse_jobs(text)
  let _ = start_inets()
  let _ =
    set_httpc_options([
      MaxSessions(concurrency),
      MaxKeepAliveLength(0),
      MaxPipelineLength(0),
    ])

  run_pool(
    local_node(),
    base_url,
    concurrency,
    0,
    reqids_new(),
    jobs,
    [],
  )
  |> list.sort(fn(left, right) { string.compare(left.id, right.id) })
}
