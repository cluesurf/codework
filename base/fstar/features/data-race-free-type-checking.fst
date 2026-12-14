module DataRaceFreeTypeChecking

module G = FStar.Ghost
module L = FStar.List.Tot
open Steel.Memory
open Steel.FractionalPermission
open Steel.Effect.Atomic
open Steel.Effect
module R = Steel.Reference

let sum_list (xs : list int) : int =
  L.fold_left (fun acc x -> acc + x) 0 xs

let read_sum (r : R.ref (list int)) (p : perm) (v : G.erased (list int))
  : Steel int (R.pts_to r p v) (fun _ -> R.pts_to r p v) =
  sum_list (R.read r)

// Splitting `full_perm` into two `half_perm` shares permits concurrent reads;
// writing requires `full_perm`, statically rejecting unsynchronized mutations.
let parallel_read_sum () : Steel (int & int) emp (fun _ -> emp) =
  let r = R.alloc [2; 4; 6] in
  R.share r;
  let res = par (fun () -> read_sum r half_perm (G.hide [2; 4; 6]))
                (fun () -> read_sum r half_perm (G.hide [2; 4; 6])) in
  R.gather r;
  R.free r;
  res
