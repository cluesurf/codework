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
  let content = read_file_bytes jobs_path in
  let jobs_list = ref [] in
  List.iter
    (fun raw ->
      let line = Code.trim_ascii raw in
      if String.length line > 0 && String.unsafe_get line 0 <> '#' then
        match Code.split_whitespace line with
        | id :: t_str :: _ -> (
            match int_of_string_opt t_str with
            | Some timeout_ms -> jobs_list := { Code.id; timeout_ms } :: !jobs_list
            | None -> ())
        | _ -> ())
    (String.split_on_char '\n' content);
  let jobs = Array.of_list (List.rev !jobs_list) in
  let results = Code.run_jobs base_url jobs concurrency in

  let completed = ref 0 in
  let failed = ref 0 in
  let checksum = ref 0L in
  Array.iter
    (fun r ->
      match r.Code.outcome with
      | Code.Ok val_ ->
          incr completed;
          checksum := Int64.add !checksum val_;
          Printf.printf "%s ok %Ld\n" r.res_id val_
      | Code.Http_error code ->
          incr failed;
          Printf.printf "%s http_error %d\n" r.res_id code
      | Code.Timeout ->
          incr failed;
          Printf.printf "%s timeout\n" r.res_id)
    results;
  Printf.printf "completed %d failed %d checksum %Ld\n" !completed !failed !checksum
