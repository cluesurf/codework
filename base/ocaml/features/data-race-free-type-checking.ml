let parallel_read_sum (slice : int array) =
  let sum () = Array.fold_left ( + ) 0 slice in
  let first = Domain.spawn sum in
  let second = Domain.spawn sum in
  [Domain.join first; Domain.join second]

let () =
  let results = parallel_read_sum [| 2; 4; 6 |] in
  List.iter (Printf.printf "%d ") results
