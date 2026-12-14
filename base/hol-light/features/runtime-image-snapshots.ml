(* HOL Light saves live OCaml heap snapshots with DMTCP/checkpointing (or Marshal). *)
let session_counter = ref 42;;

let save_snapshot path value =
  let channel = open_out_bin path in
  Marshal.to_channel channel value [];
  close_out channel;;

let resume_snapshot path =
  let channel = open_in_bin path in
  let restored : int = Marshal.from_channel channel in
  close_in channel;
  restored;;

(* In HOL Light checkpoint builds, `checkpoint ()` freezes the full loaded heap. *)
let () =
  let snapshot_bytes = Marshal.to_bytes !session_counter [] in
  let resumed : int = Marshal.from_bytes snapshot_bytes 0 in
  assert (resumed = 42);
  Printf.printf "%d\n" resumed;;
