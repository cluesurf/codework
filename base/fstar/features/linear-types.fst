module LinearTypes

open Steel.Memory
open Steel.Effect.Atomic
open Steel.Effect

assume val file_handle : Type0
assume val open_handle : file_handle -> vprop

assume val open_file (_ : unit)
  : Steel file_handle emp (fun h -> open_handle h)

assume val close_handle (h : file_handle)
  : Steel unit (open_handle h) (fun _ -> emp)

// `open_handle h` is linear: leaking `h` or closing it twice fails Steel verification.
let with_handle () : Steel unit emp (fun _ -> emp) =
  let handle = open_file () in
  close_handle handle
