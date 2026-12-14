module TracingCollection

module L = FStar.List.Tot

type node = { id : nat; label : string; next : option nat }

let heap : list node = [
  { id = 1; label = "head"; next = Some 2 };
  { id = 2; label = "middle"; next = Some 3 };
  { id = 3; label = "tail"; next = None };
  { id = 4; label = "orphanA"; next = Some 5 };
  { id = 5; label = "orphanB"; next = Some 4 };
]

let next_of (nodes : list node) (id : nat) : list nat =
  match L.find (fun n -> n.id = id) nodes with
  | Some { next = Some nxt } -> [nxt] | _ -> []

let rec mark (nodes : list node) (work seen : list nat) (fuel : nat) : Tot (list nat) (decreases fuel) =
  if fuel = 0 then seen else match work with
  | [] -> seen
  | id :: rest ->
      if L.mem id seen then mark nodes rest seen (fuel - 1)
      else mark nodes (L.append (next_of nodes id) rest) (id :: seen) (fuel - 1)

// OCaml-extracted F* uses OCaml's tracing GC; this pass keeps 1->2->3 and reclaims 4<->5.
let survivors : list node =
  let live = mark heap [1] [] 10 in L.filter (fun n -> L.mem n.id live) heap
