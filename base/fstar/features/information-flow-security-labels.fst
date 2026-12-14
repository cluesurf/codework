module InformationFlowSecurityLabels

type sec_label =
  | Public
  | Secret

let join (l1 l2 : sec_label) : sec_label =
  match l1, l2 with
  | Public, Public -> Public
  | _, _ -> Secret

type labeled (l : sec_label) (a : Type0) =
  | Labeled : value:a -> labeled l a

let add_labeled (#l1 #l2 : sec_label) (x : labeled l1 int) (y : labeled l2 int)
  : labeled (join l1 l2) int =
  Labeled (Labeled?.value x + Labeled?.value y)

let pin : labeled Secret int = Labeled 1234
let offset : labeled Public int = Labeled 1
let masked : labeled Secret int = add_labeled pin offset
// Assigning `let leaked : labeled Public int = pin` is rejected at compile time.
