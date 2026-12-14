From Coq Require Import String.
Open Scope string_scope.

(* First-class functional lenses as structured in the `coq-lens` library. *)
Record Lens (S A : Type) := MkLens {
  lens_get : S -> A;
  lens_set : A -> S -> S
}.

Arguments lens_get {S A} _ _.
Arguments lens_set {S A} _ _ _.

Definition lens_compose {S A B : Type} (outer : Lens S A) (inner : Lens A B) : Lens S B :=
  MkLens S B
    (fun s => lens_get inner (lens_get outer s))
    (fun b s => lens_set outer (lens_set inner b (lens_get outer s)) s).

Record Address := MkAddress { zip_code : string }.
Record Company := MkCompany { company_name : string; address : Address }.

Definition company_address : Lens Company Address :=
  MkLens Company Address address (fun a c => MkCompany (company_name c) a).

Definition address_zip : Lens Address string :=
  MkLens Address string zip_code (fun z _ => MkAddress z).

Definition company_address_zip : Lens Company string :=
  lens_compose company_address address_zip.

Definition order_company : Company := MkCompany "Acme" (MkAddress "94704").
Definition updated_company : Company := lens_set company_address_zip "94720" order_company.

Example lens_check :
  (lens_get company_address_zip order_company,
   lens_get company_address_zip updated_company) = ("94704", "94720") := eq_refl.
