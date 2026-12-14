type job = {
  id : string;
  timeout_ms : int;
}

type outcome =
  | Ok of int64
  | Http_error of int
  | Timeout

type job_result = {
  res_id : string;
  outcome : outcome;
}

type endpoint = {
  host_header : string;
  base_path : string;
  addr_info : Unix.addr_info;
}

let is_ws = function
  | ' ' | '\t' | '\n' | '\r' -> true
  | _ -> false

let trim_ascii s =
  let len = String.length s in
  let i = ref 0 in
  while !i < len && is_ws (String.unsafe_get s !i) do
    incr i
  done;
  let j = ref len in
  while !j > !i && is_ws (String.unsafe_get s (!j - 1)) do
    decr j
  done;
  String.sub s !i (!j - !i)

let split_whitespace s =
  let len = String.length s in
  let tokens = ref [] in
  let i = ref 0 in
  while !i < len do
    while !i < len && is_ws (String.unsafe_get s !i) do
      incr i
    done;
    let start = !i in
    while !i < len && not (is_ws (String.unsafe_get s !i)) do
      incr i
    done;
    if !i > start then
      tokens := String.sub s start (!i - start) :: !tokens
  done;
  List.rev !tokens

let percent_encode s =
  let len = String.length s in
  let buf = Buffer.create len in
  for i = 0 to len - 1 do
    let c = String.unsafe_get s i in
    if
      (c >= 'A' && c <= 'Z')
      || (c >= 'a' && c <= 'z')
      || (c >= '0' && c <= '9')
      || c = '-'
      || c = '_'
      || c = '.'
      || c = '~'
    then
      Buffer.add_char buf c
    else
      Printf.bprintf buf "%%%02X" (Char.code c)
  done;
  Buffer.contents buf

let drop_trailing_slashes s =
  let j = ref (String.length s) in
  while !j > 0 && String.unsafe_get s (!j - 1) = '/' do
    decr j
  done;
  String.sub s 0 !j

let parse_base_url base_url =
  let prefix = "http://" in
  let plen = String.length prefix in
  let rest =
    if String.length base_url >= plen && String.sub base_url 0 plen = prefix then
      String.sub base_url plen (String.length base_url - plen)
    else
      base_url
  in
  let authority, base_path =
    match String.index_opt rest '/' with
    | None -> rest, ""
    | Some idx ->
        String.sub rest 0 idx,
        drop_trailing_slashes (String.sub rest idx (String.length rest - idx))
  in
  let host, port_str =
    match String.rindex_opt authority ':' with
    | None -> authority, "80"
    | Some idx ->
        String.sub authority 0 idx,
        String.sub authority (idx + 1) (String.length authority - idx - 1)
  in
  let infos =
    Unix.getaddrinfo host port_str [Unix.AI_SOCKTYPE Unix.SOCK_STREAM]
  in
  match infos with
  | [] ->
      prerr_endline ("Failed to resolve " ^ authority);
      exit 1
  | ai :: _ ->
      { host_header = authority; base_path; addr_info = ai }

let find_substring haystack needle start =
  let hlen = String.length haystack in
  let nlen = String.length needle in
  if nlen = 0 then Some start
  else if start + nlen > hlen then None
  else
    let found = ref None in
    let i = ref start in
    while !i + nlen <= hlen && !found = None do
      let ok = ref true in
      let j = ref 0 in
      while !j < nlen && !ok do
        if String.unsafe_get haystack (!i + !j) <> String.unsafe_get needle !j then
          ok := false;
        incr j
      done;
      if !ok then found := Some !i;
      incr i
    done;
    !found

let find_header_end resp =
  match find_substring resp "\r\n\r\n" 0 with
  | Some p -> Some (p, p + 4)
  | None -> (
      match find_substring resp "\n\n" 0 with
      | Some p -> Some (p, p + 2)
      | None -> None)

let contains_substring_ci haystack needle =
  let h = String.lowercase_ascii haystack in
  let n = String.lowercase_ascii needle in
  find_substring h n 0 <> None

let decode_chunked raw_body =
  let len = String.length raw_body in
  let out = Buffer.create len in
  let pos = ref 0 in
  let ok = ref true in
  let done_flag = ref false in
  while !pos < len && !ok && not !done_flag do
    match find_substring raw_body "\r\n" !pos with
    | None -> ok := false
    | Some line_end ->
        let size_line = String.sub raw_body !pos (line_end - !pos) in
        let hex_part =
          match String.index_opt size_line ';' with
          | None -> trim_ascii size_line
          | Some semi -> trim_ascii (String.sub size_line 0 semi)
        in
        let chunk_len =
          try int_of_string ("0x" ^ hex_part)
          with Failure _ -> -1
        in
        if chunk_len < 0 then
          ok := false
        else begin
          pos := line_end + 2;
          if chunk_len = 0 then
            done_flag := true
          else if !pos + chunk_len > len then
            ok := false
          else begin
            Buffer.add_substring out raw_body !pos chunk_len;
            pos := !pos + chunk_len;
            if !pos + 2 <= len && String.sub raw_body !pos 2 = "\r\n" then
              pos := !pos + 2
          end
        end
  done;
  if !ok then Some (Buffer.contents out) else None

let parse_http_response resp =
  match find_header_end resp with
  | None -> Timeout
  | Some (hdr_end, body_start) -> (
      let headers = String.sub resp 0 hdr_end in
      let first_line =
        match String.index_opt headers '\n' with
        | None -> headers
        | Some nl -> String.sub headers 0 nl
      in
      let status_opt =
        match split_whitespace first_line with
        | _ :: code_str :: _ -> int_of_string_opt code_str
        | _ -> None
      in
      match status_opt with
      | None -> Timeout
      | Some code when code <> 200 -> Http_error code
      | Some _ ->
          let raw_body = String.sub resp body_start (String.length resp - body_start) in
          let is_chunked =
            contains_substring_ci headers "transfer-encoding:"
            && contains_substring_ci headers "chunked"
          in
          let body_opt =
            if is_chunked then decode_chunked raw_body else Some raw_body
          in
          (match body_opt with
          | None -> Timeout
          | Some body -> (
              let trimmed = trim_ascii body in
              match Int64.of_string_opt trimmed with
              | Some v -> Ok v
              | None -> Timeout)))

let rec select_retry r w e timeout =
  try Unix.select r w e timeout
  with Unix.Unix_error (Unix.EINTR, _, _) -> select_retry r w e timeout

let close_quietly fd =
  try Unix.close fd with _ -> ()

let execute_job ep job =
  let deadline = Unix.gettimeofday () +. (float_of_int job.timeout_ms /. 1000.0) in
  let remaining () = deadline -. Unix.gettimeofday () in
  let ai = ep.addr_info in
  let sock =
    try Some (Unix.socket ai.Unix.ai_family ai.Unix.ai_socktype ai.Unix.ai_protocol)
    with _ -> None
  in
  match sock with
  | None -> { res_id = job.id; outcome = Timeout }
  | Some fd ->
      let result =
        try
          Unix.set_nonblock fd;
          let connected =
            try
              Unix.connect fd ai.Unix.ai_addr;
              true
            with
            | Unix.Unix_error ((Unix.EINPROGRESS | Unix.EWOULDBLOCK | Unix.EAGAIN), _, _) ->
                let rem = remaining () in
                if rem <= 0.0 then false
                else begin
                  let _, w, _ = select_retry [] [fd] [] rem in
                  match w with
                  | [] -> false
                  | _ -> (
                      match Unix.getsockopt_error fd with
                      | None -> true
                      | Some _ -> false)
                end
            | _ -> false
          in
          if not connected then Timeout
          else begin
            let req =
              Printf.sprintf
                "GET %s/job/%s HTTP/1.1\r\nHost: %s\r\nConnection: close\r\n\r\n"
                ep.base_path
                (percent_encode job.id)
                ep.host_header
            in
            let req_bytes = Bytes.of_string req in
            let req_len = Bytes.length req_bytes in
            let sent = ref 0 in
            let write_ok = ref true in
            while !sent < req_len && !write_ok do
              let rem = remaining () in
              if rem <= 0.0 then
                write_ok := false
              else
                let _, w, _ = select_retry [] [fd] [] rem in
                if w = [] then
                  write_ok := false
                else begin
                  try
                    let n = Unix.send fd req_bytes !sent (req_len - !sent) [] in
                    if n <= 0 then write_ok := false else sent := !sent + n
                  with
                  | Unix.Unix_error ((Unix.EAGAIN | Unix.EWOULDBLOCK | Unix.EINTR), _, _) -> ()
                  | _ -> write_ok := false
                end
            done;
            if not !write_ok then Timeout
            else begin
              let resp_buf = Buffer.create 512 in
              let recv_buf = Bytes.create 4096 in
              let read_ok = ref true in
              let eof = ref false in
              while !read_ok && not !eof do
                let rem = remaining () in
                if rem <= 0.0 then
                  read_ok := false
                else
                  let r, _, _ = select_retry [fd] [] [] rem in
                  if r = [] then
                    read_ok := false
                  else begin
                    try
                      let n = Unix.recv fd recv_buf 0 4096 [] in
                      if n = 0 then
                        eof := true
                      else
                        Buffer.add_subbytes resp_buf recv_buf 0 n
                    with
                    | Unix.Unix_error ((Unix.EAGAIN | Unix.EWOULDBLOCK | Unix.EINTR), _, _) -> ()
                    | _ -> read_ok := false
                  end
              done;
              if not !read_ok then Timeout
              else parse_http_response (Buffer.contents resp_buf)
            end
          end
        with _ -> Timeout
      in
      close_quietly fd;
      { res_id = job.id; outcome = result }

let read_file_bytes path =
  let ic = open_in_bin path in
  let len = in_channel_length ic in
  let data = really_input_string ic len in
  close_in ic;
  data

let () =
  Sys.set_signal Sys.sigpipe Sys.Signal_ignore;
  if Array.length Sys.argv < 4 then begin
    prerr_endline "Usage: program <base_url> <jobs_file> <concurrency>";
    exit 1
  end;
  let base_url = Sys.argv.(1) in
  let jobs_path = Sys.argv.(2) in
  let concurrency =
    max 1 (try int_of_string Sys.argv.(3) with Failure _ -> 4)
  in
  let ep = parse_base_url base_url in
  let content = read_file_bytes jobs_path in
  let jobs_list = ref [] in
  List.iter
    (fun raw ->
      let line = trim_ascii raw in
      if String.length line > 0 && String.unsafe_get line 0 <> '#' then
        match split_whitespace line with
        | id :: t_str :: _ -> (
            match int_of_string_opt t_str with
            | Some timeout_ms -> jobs_list := { id; timeout_ms } :: !jobs_list
            | None -> ())
        | _ -> ())
    (String.split_on_char '\n' content);
  let jobs = Array.of_list (List.rev !jobs_list) in
  let job_count = Array.length jobs in
  let results =
    Array.init job_count (fun i -> { res_id = jobs.(i).id; outcome = Timeout })
  in
  let worker_count = min concurrency job_count in
  if worker_count > 0 then begin
    let next_idx = ref 0 in
    let mtx = Mutex.create () in
    let worker () =
      let running = ref true in
      while !running do
        Mutex.lock mtx;
        let idx = !next_idx in
        if idx < job_count then next_idx := idx + 1;
        Mutex.unlock mtx;
        if idx >= job_count then
          running := false
        else
          results.(idx) <- execute_job ep jobs.(idx)
      done
    in
    let threads = Array.init worker_count (fun _ -> Thread.create worker ()) in
    Array.iter Thread.join threads
  end;
  Array.sort (fun a b -> String.compare a.res_id b.res_id) results;

  let completed = ref 0 in
  let failed = ref 0 in
  let checksum = ref 0L in
  Array.iter
    (fun r ->
      match r.outcome with
      | Ok val_ ->
          incr completed;
          checksum := Int64.add !checksum val_;
          Printf.printf "%s ok %Ld\n" r.res_id val_
      | Http_error code ->
          incr failed;
          Printf.printf "%s http_error %d\n" r.res_id code
      | Timeout ->
          incr failed;
          Printf.printf "%s timeout\n" r.res_id)
    results;
  Printf.printf "completed %d failed %d checksum %Ld\n" !completed !failed !checksum
