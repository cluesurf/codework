let read_file_bytes path =
  let ic = open_in_bin path in
  let len = in_channel_length ic in
  let data = really_input_string ic len in
  close_in ic;
  data

let is_header_ws = function
  | ' ' | '\t' | '\n' | '\r' -> true
  | _ -> false

let parse_p6_header buf =
  let len = String.length buf in
  let i = ref 0 in
  let tokens = ref [] in
  let token_count = ref 0 in
  while !token_count < 4 && !i < len do
    while !i < len && is_header_ws (String.unsafe_get buf !i) do
      incr i
    done;
    if !i < len && String.unsafe_get buf !i = '#' then begin
      while !i < len && String.unsafe_get buf !i <> '\n' do
        incr i
      done
    end else begin
      let start = !i in
      while
        !i < len
        &&
        let c = String.unsafe_get buf !i in
        (not (is_header_ws c)) && c <> '#'
      do
        incr i
      done;
      if !i > start then begin
        tokens := String.sub buf start (!i - start) :: !tokens;
        incr token_count
      end
    end
  done;
  match List.rev !tokens with
  | ["P6"; w_str; h_str; m_str] ->
      let w = int_of_string w_str in
      let h = int_of_string h_str in
      let maxval = int_of_string m_str in
      if w < 1 || h < 1 || maxval <> 255 then begin
        prerr_endline "Invalid P6 dimensions or maxval";
        exit 1
      end;
      (w, h, !i + 1)
  | _ ->
      prerr_endline "Invalid P6 PPM header";
      exit 1

let () =
  if Array.length Sys.argv < 5 then begin
    prerr_endline "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]";
    exit 1
  end;
  let input_path = Sys.argv.(1) in
  let output_path = Sys.argv.(2) in
  let out_w = int_of_string Sys.argv.(3) in
  let out_h = int_of_string Sys.argv.(4) in
  let workers =
    if Array.length Sys.argv > 5 then
      max 1 (try int_of_string Sys.argv.(5) with Failure _ -> 1)
    else
      1
  in
  if out_w < 1 || out_h < 1 then begin
    prerr_endline "Invalid output dimensions";
    exit 1
  end;

  let raw = read_file_bytes input_path in
  let in_w, in_h, data_offset = parse_p6_header raw in
  let in_count = in_w * in_h in
  if String.length raw < data_offset + in_count * 3 then begin
    prerr_endline "Truncated P6 pixel payload";
    exit 1
  end;

  let pixels, min_byte, max_byte, sum =
    Code.process_image raw in_w in_h data_offset out_w out_h workers
  in

  let header = Printf.sprintf "P5\n%d %d\n255\n" out_w out_h in
  let oc = open_out_bin output_path in
  output_string oc header;
  output_bytes oc pixels;
  close_out oc;

  let mean = Int64.to_float sum /. float_of_int (out_w * out_h) in
  Printf.printf "dimensions %dx%d min %d max %d mean %.4f sum %Ld\n"
    out_w out_h min_byte max_byte mean sum
