module UniversePolymorphism

let id (#a : Type u#a) (x : a) : a = x

let same_nat : nat = id #nat 42
let same_type : Type u#0 = id #(Type u#0) nat

let verify_universe () : Lemma (same_nat == 42) = ()
