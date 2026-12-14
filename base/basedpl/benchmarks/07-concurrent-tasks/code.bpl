⍝ 07-concurrent-tasks in BasedPL (bounded worker pool + keyed result aggregation)

ExecuteJob ← {
  base_url ← ⍺
  job_id ← 0 ⌷ ⍵
  timeout_ms ← 1 ⌷ ⍵
  url ← base_url , "/job/" , job_id
  reply ← •http.get [url timeout_ms]
  status ← 0 ⌷ reply
  body ← 1 ⌷ reply
  status = 0ₓ : [job_id "timeout" 0ₓ]
  status ≠ 200ₓ : [job_id "http_error" status]
  [job_id "ok" (•parse_int (•str.trim body))]
}

RunConcurrentJobs ← {
  base_url ← 0 ⌷ ⍵
  jobs ← 1 ⌷ ⍵
  concurrency ← 2 ⌷ ⍵
  workers ← 1ₓ ⌈ (concurrency ⌊ ≢ jobs)

  results ← •task.map_bounded [workers { base_url ExecuteJob ⍵ } jobs]
  ids ← { 0 ⌷ ⍵ }¨ results
  ordered ← (⍋ ids) ⌷ results

  ok_mask ← { (1 ⌷ ⍵) ≡ "ok" }¨ ordered
  completed ← +/ ok_mask
  failed ← (≢ ordered) - completed
  checksum ← +/ (⍸ ok_mask) ⌷ ({ 2 ⌷ ⍵ }¨ ordered)

  lines ← {
    job_id ← 0 ⌷ ⍵
    kind ← 1 ⌷ ⍵
    value ← 2 ⌷ ⍵
    kind ≡ "ok" : job_id , " ok " , (•fmt_int value)
    kind ≡ "http_error" : job_id , " http_error " , (•fmt_int value)
    job_id , " timeout"
  }¨ ordered

  lines , ["completed " , (•fmt_int completed) , " failed " , (•fmt_int failed) , " checksum " , (•fmt_int checksum)]
}
