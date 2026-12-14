Set Universe Polymorphism.

Definition id@{u} {A : Type@{u}} (x : A) : A := x.

(* Instantiated at level 0 for values and at level 1 for types. *)
Example id_value : id 42 = 42 := eq_refl.
Example id_type : id nat = nat := eq_refl.
