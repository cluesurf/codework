Fixpoint less_or_equal (x y : nat) : bool :=
  match x, y with
  | 0, _ => true
  | S _, 0 => false
  | S x', S y' => less_or_equal x' y'
  end.

Lemma less_or_equal_total :
  forall x y : nat, less_or_equal x y = false -> less_or_equal y x = true.
Proof.
  induction x as [| x' IH]; intros [| y']; simpl; intro H.
  - discriminate H.
  - discriminate H.
  - reflexivity.
  - apply IH. exact H.
Qed.

Inductive Sorted : list nat -> Prop :=
| sorted_nil : Sorted nil
| sorted_single : forall x : nat, Sorted (cons x nil)
| sorted_cons :
    forall (x y : nat) (rest : list nat),
      less_or_equal x y = true ->
      Sorted (cons y rest) ->
      Sorted (cons x (cons y rest)).

Fixpoint insert (x : nat) (xs : list nat) : list nat :=
  match xs with
  | nil => cons x nil
  | cons head tail =>
      if less_or_equal x head
      then cons x (cons head tail)
      else cons head (insert x tail)
  end.

Fixpoint member (x : nat) (xs : list nat) : Prop :=
  match xs with
  | nil => False
  | cons head tail => x = head \/ member x tail
  end.

Theorem insert_preserves_sorted :
  forall (x : nat) (xs : list nat), Sorted xs -> Sorted (insert x xs).
Proof.
  intros x xs Hsorted.
  induction Hsorted as [| y | a b rest Hab Hrest IH].
  - simpl. apply sorted_single.
  - simpl. destruct (less_or_equal x y) eqn:Exy.
    + apply sorted_cons. exact Exy. apply sorted_single.
    + apply sorted_cons. apply less_or_equal_total. exact Exy. apply sorted_single.
  - simpl. destruct (less_or_equal x a) eqn:Exa.
    + apply sorted_cons.
      * exact Exa.
      * apply sorted_cons; assumption.
    + simpl in IH. destruct (less_or_equal x b) eqn:Exb.
      * apply sorted_cons.
        -- apply less_or_equal_total. exact Exa.
        -- exact IH.
      * apply sorted_cons.
        -- exact Hab.
        -- exact IH.
Qed.

Theorem insert_membership :
  forall (x y : nat) (xs : list nat),
    member y (insert x xs) <-> y = x \/ member y xs.
Proof.
  intros x y xs.
  induction xs as [| head tail IH].
  - simpl. split; intro H.
    + exact H.
    + exact H.
  - simpl. destruct (less_or_equal x head).
    + simpl. split; intro H; exact H.
    + simpl. split; intro H.
      * destruct H as [Hhead | Htail].
        -- right. left. exact Hhead.
        -- apply IH in Htail. destruct Htail as [Hx | Ht].
           ++ left. exact Hx.
           ++ right. right. exact Ht.
      * destruct H as [Hx | [Hhead | Ht]].
        -- right. apply IH. left. exact Hx.
        -- left. exact Hhead.
        -- right. apply IH. right. exact Ht.
Qed.
