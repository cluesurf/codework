module GhostState

module G = FStar.Ghost
module Seq = FStar.Seq

type tracked_stack = {
  top : option int;
  history : G.erased (Seq.seq int);
}

let empty_stack : tracked_stack = {
  top = None;
  history = G.hide Seq.empty;
}

let push (s : tracked_stack) (x : int) : tracked_stack = {
  top = Some x;
  history = G.elift1 (fun h -> Seq.snoc h x) s.history;
}

let push_matches_history (s : tracked_stack) (x : int)
  : Lemma (let s' = push s x in
           s'.top == Some (Seq.last (G.reveal s'.history))) =
  ()
