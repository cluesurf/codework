-- Outcome kinds: 0 = ok, 1 = http_error, 2 = timeout

def sort_results [m] (ids_in: [m]i64) (kinds_in: [m]i64) (details_in: [m]i64) : ([m]i64, [m]i64, [m]i64) =
  if m <= 1
  then (ids_in, kinds_in, details_in)
  else
    let (id_out, k_out, d_out, _) =
      loop (i_arr, k_arr, d_arr, width) = (copy ids_in, copy kinds_in, copy details_in, 1i64) while width < m do
        let (i_next, k_next, d_next, _) =
          loop (di, dk, dd, left) = (copy i_arr, copy k_arr, copy d_arr, 0i64) while left < m do
            let mid = i64.min (left + width) m
            let right = i64.min (left + 2 * width) m
            let (di, dk, dd, _, _, _) =
              loop (di, dk, dd, p, q, out_idx) = (di, dk, dd, left, mid, left) while out_idx < right do
                let take_left =
                  if p < mid && q < right
                  then i_arr[p] <= i_arr[q]
                  else p < mid
                in if take_left
                   then (di with [out_idx] = i_arr[p], dk with [out_idx] = k_arr[p], dd with [out_idx] = d_arr[p], p + 1, q, out_idx + 1)
                   else (di with [out_idx] = i_arr[q], dk with [out_idx] = k_arr[q], dd with [out_idx] = d_arr[q], p, q + 1, out_idx + 1)
            in (di, dk, dd, left + 2 * width)
        in (i_next, k_next, d_next, width * 2)
    in (id_out, k_out, d_out)

def run_concurrent_tasks [m] (ids: [m]i64) (timeouts_ms: [m]i64) (delays_ms: [m]i64) (statuses: [m]i64) (values: [m]i64) (concurrency: i64) : ([m]i64, [m]i64, [m]i64, i64, i64, i64) =
  let bound = i64.max 1 concurrency
  let (out_kinds, out_details, _) =
    loop (ks, ds, start) = (replicate m 2i64, replicate m 0i64, 0i64) while start < m do
      let stop = i64.min m (start + bound)
      let batch_len = stop - start
      let batch_res =
        tabulate batch_len (\offset ->
          let idx = start + offset
          in if delays_ms[idx] > timeouts_ms[idx] + 50
             then (2i64, 0i64)
             else if statuses[idx] != 200
             then (1i64, statuses[idx])
             else (0i64, values[idx]))
      let batch_idxs = map (\offset -> start + offset) (iota batch_len)
      let batch_ks = map (.0) batch_res
      let batch_ds = map (.1) batch_res
      in (scatter ks batch_idxs batch_ks, scatter ds batch_idxs batch_ds, stop)
  let (s_ids, s_kinds, s_details) = sort_results ids out_kinds out_details
  let ok_count = reduce (+) 0i64 (map (\k -> if k == 0 then 1 else 0) s_kinds)
  let fail_count = m - ok_count
  let checksum = reduce (+) 0i64 (map2 (\k d -> if k == 0 then d else 0) s_kinds s_details)
  in (s_ids, s_kinds, s_details, ok_count, fail_count, checksum)
