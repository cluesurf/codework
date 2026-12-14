module StructuredConcurrency

open FStar.Mul
open Steel.Memory
open Steel.Effect.Atomic
open Steel.Effect

let left_task () : Steel int emp (fun _ -> emp) =
  2 * 21

let right_task () : Steel int emp (fun _ -> emp) =
  1 + 1

// `par` spawns both tasks and joins them before leaving `scoped_sum`.
let scoped_sum () : Steel int emp (fun _ -> emp) =
  let a, b = par left_task right_task in
  a + b
