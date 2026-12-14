module [
    JobInput,
    Outcome,
    JobResult,
    strip_trailing_slash,
    percent_encode,
    format_timeout_sec,
    parse_jobs,
    parse_curl_output,
    sort_results,
]

JobInput : {
    id : Str,
    timeout_ms : U64,
}

Outcome : [
    JobOk(I64),
    JobHttpError(U64),
    JobTimeout,
]

JobResult : {
    id : Str,
    outcome : Outcome,
}

strip_trailing_slash : Str -> Str
strip_trailing_slash = |url| {
    bytes = Str.to_utf8(url)
    var $end = List.len(bytes)
    while $end > 0 && Result.with_default(List.get(bytes, $end - 1), 0) == 47 {
        $end = $end - 1
    }
    Result.with_default(Str.from_utf8(List.take_first(bytes, $end)), url)
}

percent_encode : Str -> Str
percent_encode = |s| {
    hex = Str.to_utf8("0123456789ABCDEF")
    bytes = Str.to_utf8(s)
    var $out : List(U8) = []
    for c in bytes {
        safe = (c >= 65 && c <= 90) || (c >= 97 && c <= 122) ||
            (c >= 48 && c <= 57) || c == 45 || c == 95 || c == 46 || c == 126
        if safe {
            $out = List.append($out, c)
        } else {
            hi = Num.to_u64(Num.shift_right_zf_by(c, 4))
            lo = Num.to_u64(Num.bitwise_and(c, 0x0F))
            $out = List.append($out, 37)
            $out = List.append($out, Result.with_default(List.get(hex, hi), 48))
            $out = List.append($out, Result.with_default(List.get(hex, lo), 48))
        }
    }
    Result.with_default(Str.from_utf8($out), s)
}

format_timeout_sec : U64 -> Str
format_timeout_sec = |ms| {
    clamped = if ms < 1 { 1 } else { ms }
    secs = clamped // 1000
    rem = clamped % 1000
    var $rem_str = Num.to_str(rem)
    while List.len(Str.to_utf8($rem_str)) < 3 {
        $rem_str = "0${$rem_str}"
    }
    "${Num.to_str(secs)}.${$rem_str}"
}

parse_jobs : Str -> List(JobInput)
parse_jobs = |text| {
    var $jobs : List(JobInput) = []
    for raw in Str.split_on(text, "\n") {
        line = Str.trim(raw)
        if Str.is_empty(line) || Str.starts_with(line, "#") {
            continue
        }
        parts = Str.split_on(Str.replace_each(line, "\t", " "), " ")
            |> List.keep_if(|p| !Str.is_empty(p))
        match parts {
            [id, timeout_str, ..] =>
                match Str.to_u64(timeout_str) {
                    Ok(tms) => {
                        $jobs = List.append($jobs, { id, timeout_ms: tms })
                    }
                    Err(_) => {}
                }
            _ => {}
        }
    }
    $jobs
}

compare_ascii : List(U8), List(U8) -> [LT, EQ, GT]
compare_ascii = |a, b| {
    len_a = List.len(a)
    len_b = List.len(b)
    min_len = if len_a < len_b { len_a } else { len_b }
    var $i : U64 = 0
    while $i < min_len {
        ba = Result.with_default(List.get(a, $i), 0)
        bb = Result.with_default(List.get(b, $i), 0)
        if ba < bb { return LT }
        if ba > bb { return GT }
        $i = $i + 1
    }
    if len_a < len_b { LT } else if len_a > len_b { GT } else { EQ }
}

parse_curl_output : Str, List(U8) -> JobResult
parse_curl_output = |id, raw_bytes| {
    text = Result.with_default(Str.from_utf8(raw_bytes), "")
    lines = Str.split_on(text, "\n")
    count = List.len(lines)
    if count == 0 {
        return { id, outcome: JobTimeout }
    }
    code_str = Str.trim(Result.with_default(List.get(lines, count - 1), ""))
    body_str = Str.trim(Str.join_with(List.take_first(lines, count - 1), "\n"))
    match Str.to_u64(code_str) {
        Ok(200) =>
            match Str.to_i64(body_str) {
                Ok(v) => { id, outcome: JobOk(v) }
                Err(_) => { id, outcome: JobTimeout }
            }
        Ok(code) =>
            if code > 0 {
                { id, outcome: JobHttpError(code) }
            } else {
                { id, outcome: JobTimeout }
            }
        Err(_) => { id, outcome: JobTimeout }
    }
}

sort_results : List(JobResult) -> List(JobResult)
sort_results = |results| {
    List.sort_with(results, |a, b| compare_ascii(Str.to_utf8(a.id), Str.to_utf8(b.id)))
}
