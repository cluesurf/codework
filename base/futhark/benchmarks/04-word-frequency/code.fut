def is_ascii_alpha (b: u8) : bool =
  (b >= 'A' && b <= 'Z') || (b >= 'a' && b <= 'z')

def to_lower (b: u8) : u8 =
  if b >= 'A' && b <= 'Z' then b + 32 else b

def cmp_span [n] (text: [n]u8) (s1: i64) (l1: i64) (s2: i64) (l2: i64) : i64 =
  let lim = i64.min l1 l2
  let (ord, _) =
    loop (res, k) = (0i64, 0i64) while res == 0 && k < lim do
      let c1 = to_lower text[s1 + k]
      let c2 = to_lower text[s2 + k]
      let res' = if c1 < c2 then -1 else if c1 > c2 then 1 else 0
      in (res', k + 1)
  in if ord != 0 then ord
     else if l1 < l2 then -1
     else if l1 > l2 then 1
     else 0

def sort_spans [n][m] (text: [n]u8) (starts_in: [m]i64) (lens_in: [m]i64) : ([m]i64, [m]i64) =
  if m <= 1
  then (starts_in, lens_in)
  else
    let (s_out, l_out, _) =
      loop (s_arr, l_arr, width) = (copy starts_in, copy lens_in, 1i64) while width < m do
        let (s_next, l_next, _) =
          loop (dst_s, dst_l, left) = (copy s_arr, copy l_arr, 0i64) while left < m do
            let mid = i64.min (left + width) m
            let right = i64.min (left + 2 * width) m
            let (ds, dl, _, _, _) =
              loop (ds, dl, i, j, k) = (dst_s, dst_l, left, mid, left) while k < right do
                let take_left =
                  if i < mid && j < right
                  then cmp_span text s_arr[i] l_arr[i] s_arr[j] l_arr[j] <= 0
                  else i < mid
                in if take_left
                   then (ds with [k] = s_arr[i], dl with [k] = l_arr[i], i + 1, j, k + 1)
                   else (ds with [k] = s_arr[j], dl with [k] = l_arr[j], i, j + 1, k + 1)
            in (ds, dl, left + 2 * width)
        in (s_next, l_next, width * 2)
    in (s_out, l_out)

def sort_by_freq [n][m] (text: [n]u8) (starts_in: [m]i64) (lens_in: [m]i64) (counts_in: [m]i64) : ([m]i64, [m]i64, [m]i64) =
  if m <= 1
  then (starts_in, lens_in, counts_in)
  else
    let (s_out, l_out, c_out, _) =
      loop (s_arr, l_arr, c_arr, width) = (copy starts_in, copy lens_in, copy counts_in, 1i64) while width < m do
        let (s_next, l_next, c_next, _) =
          loop (dst_s, dst_l, dst_c, left) = (copy s_arr, copy l_arr, copy c_arr, 0i64) while left < m do
            let mid = i64.min (left + width) m
            let right = i64.min (left + 2 * width) m
            let (ds, dl, dc, _, _, _) =
              loop (ds, dl, dc, i, j, k) = (dst_s, dst_l, dst_c, left, mid, left) while k < right do
                let take_left =
                  if i < mid && j < right
                  then
                    if c_arr[i] != c_arr[j]
                    then c_arr[i] > c_arr[j]
                    else cmp_span text s_arr[i] l_arr[i] s_arr[j] l_arr[j] <= 0
                  else i < mid
                in if take_left
                   then (ds with [k] = s_arr[i], dl with [k] = l_arr[i], dc with [k] = c_arr[i], i + 1, j, k + 1)
                   else (ds with [k] = s_arr[j], dl with [k] = l_arr[j], dc with [k] = c_arr[j], i, j + 1, k + 1)
            in (ds, dl, dc, left + 2 * width)
        in (s_next, l_next, c_next, width * 2)
    in (s_out, l_out, c_out)

def word_frequency [n] (text: [n]u8) (top_n: i64) : (i64, i64, []i64, []i64, []i64) =
  if n == 0
  then (0i64, 0i64, [], [], [])
  else
    let (raw_starts, raw_lens, total_words, cur_start, in_word) =
      loop (ss, ls, cnt, cs, iw) = (replicate n 0i64, replicate n 0i64, 0i64, 0i64, false) for i < n do
        if is_ascii_alpha text[i]
        then
          if iw
          then (ss, ls, cnt, cs, true)
          else (ss, ls, cnt, i, true)
        else
          if iw
          then (ss with [cnt] = cs, ls with [cnt] = i - cs, cnt + 1, 0i64, false)
          else (ss, ls, cnt, 0i64, false)
    let (raw_starts, raw_lens, total_words) =
      if in_word
      then (raw_starts with [total_words] = cur_start, raw_lens with [total_words] = n - cur_start, total_words + 1)
      else (raw_starts, raw_lens, total_words)
    in if total_words == 0
       then (0i64, 0i64, [], [], [])
       else
         let (sorted_s, sorted_l) = sort_spans text raw_starts[:total_words] raw_lens[:total_words]
         let (u_s, u_l, u_c, unique_count) =
           loop (us, ul, uc, u_idx) = (replicate total_words 0i64, replicate total_words 0i64, replicate total_words 0i64, 0i64) for i < total_words do
             if i == 0
             then (us with [0] = sorted_s[0], ul with [0] = sorted_l[0], uc with [0] = 1, 1)
             else
               let same = cmp_span text sorted_s[i] sorted_l[i] us[u_idx - 1] ul[u_idx - 1] == 0
               in if same
                  then (us, ul, uc with [u_idx - 1] = uc[u_idx - 1] + 1, u_idx)
                  else (us with [u_idx] = sorted_s[i], ul with [u_idx] = sorted_l[i], uc with [u_idx] = 1, u_idx + 1)
         let (top_s, top_l, top_c) = sort_by_freq text u_s[:unique_count] u_l[:unique_count] u_c[:unique_count]
         let k = i64.max 0 (i64.min top_n unique_count)
         in (total_words, unique_count, top_s[:k], top_l[:k], top_c[:k])
