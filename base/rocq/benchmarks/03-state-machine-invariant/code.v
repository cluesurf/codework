Inductive ProcessPhase : Type :=
| Idle : ProcessPhase
| Waiting : ProcessPhase
| Critical : ProcessPhase.

Inductive LockOwner : Type :=
| Nobody : LockOwner
| First : LockOwner
| Second : LockOwner.

Record State : Type := mkState {
  processOne : ProcessPhase;
  processTwo : ProcessPhase;
  lockOwner : LockOwner
}.

Definition initialState : State := mkState Idle Idle Nobody.

Definition invariant (state : State) : Prop :=
  (processOne state = Critical -> lockOwner state = First) /\
  (processTwo state = Critical -> lockOwner state = Second).

Definition mutualExclusion (state : State) : Prop :=
  ~ (processOne state = Critical /\ processTwo state = Critical).

Inductive Step : State -> State -> Prop :=
| requestOne : forall p2 owner,
    Step (mkState Idle p2 owner) (mkState Waiting p2 owner)
| enterOne : forall p2,
    Step (mkState Waiting p2 Nobody) (mkState Critical p2 First)
| leaveOne : forall p2,
    Step (mkState Critical p2 First) (mkState Idle p2 Nobody)
| requestTwo : forall p1 owner,
    Step (mkState p1 Idle owner) (mkState p1 Waiting owner)
| enterTwo : forall p1,
    Step (mkState p1 Waiting Nobody) (mkState p1 Critical Second)
| leaveTwo : forall p1,
    Step (mkState p1 Critical Second) (mkState p1 Idle Nobody).

Inductive Reachable : State -> Prop :=
| reachInit : Reachable initialState
| reachStep : forall s s', Reachable s -> Step s s' -> Reachable s'.

Theorem invariant_implies_mutex :
  forall state : State, invariant state -> mutualExclusion state.
Proof.
  intros state [H1 H2] [Hc1 Hc2].
  specialize (H1 Hc1).
  specialize (H2 Hc2).
  rewrite H1 in H2.
  discriminate H2.
Qed.

Theorem initial_invariant : invariant initialState.
Proof.
  split; simpl; intro H; discriminate H.
Qed.

Theorem step_preserves_invariant :
  forall s s' : State, invariant s -> Step s s' -> invariant s'.
Proof.
  intros s s' [H1 H2] Hstep.
  destruct Hstep; simpl in *.
  - split.
    + intro H. discriminate H.
    + exact H2.
  - split.
    + intros _. reflexivity.
    + intro Hc2. specialize (H2 Hc2). discriminate H2.
  - split.
    + intro H. discriminate H.
    + intro Hc2. specialize (H2 Hc2). discriminate H2.
  - split.
    + exact H1.
    + intro H. discriminate H.
  - split.
    + intro Hc1. specialize (H1 Hc1). discriminate H1.
    + intros _. reflexivity.
  - split.
    + intro Hc1. specialize (H1 Hc1). discriminate H1.
    + intro H. discriminate H.
Qed.

Theorem reachable_invariant :
  forall state : State, Reachable state -> invariant state.
Proof.
  intros state Hreach.
  induction Hreach as [| s s' _ IH Hstep].
  - exact initial_invariant.
  - exact (step_preserves_invariant s s' IH Hstep).
Qed.

Theorem reachable_mutual_exclusion :
  forall state : State, Reachable state -> mutualExclusion state.
Proof.
  intros state Hreach.
  apply invariant_implies_mutex.
  apply reachable_invariant.
  exact Hreach.
Qed.
