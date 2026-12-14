module Code where

data ⊥ : Set where

¬_ : Set → Set
¬ A = A → ⊥

data _≡_ {A : Set} (x : A) : A → Set where
  refl : x ≡ x

infix 4 _≡_

record _×_ (A B : Set) : Set where
  constructor _,_
  field
    first  : A
    second : B

infixr 2 _×_

data ProcessPhase : Set where
  Idle     : ProcessPhase
  Waiting  : ProcessPhase
  Critical : ProcessPhase

data LockOwner : Set where
  Nobody : LockOwner
  First  : LockOwner
  Second : LockOwner

record State : Set where
  constructor mkState
  field
    processOne : ProcessPhase
    processTwo : ProcessPhase
    lockOwner  : LockOwner

open State public

initialState : State
initialState = mkState Idle Idle Nobody

Invariant : State → Set
Invariant state =
  (processOne state ≡ Critical → lockOwner state ≡ First) ×
  (processTwo state ≡ Critical → lockOwner state ≡ Second)

MutualExclusion : State → Set
MutualExclusion state = ¬ (processOne state ≡ Critical × processTwo state ≡ Critical)

data Step : State → State → Set where
  requestOne : ∀ {p2 owner} → Step (mkState Idle p2 owner) (mkState Waiting p2 owner)
  enterOne   : ∀ {p2} → Step (mkState Waiting p2 Nobody) (mkState Critical p2 First)
  leaveOne   : ∀ {p2} → Step (mkState Critical p2 First) (mkState Idle p2 Nobody)
  requestTwo : ∀ {p1 owner} → Step (mkState p1 Idle owner) (mkState p1 Waiting owner)
  enterTwo   : ∀ {p1} → Step (mkState p1 Waiting Nobody) (mkState p1 Critical Second)
  leaveTwo   : ∀ {p1} → Step (mkState p1 Critical Second) (mkState p1 Idle Nobody)

data Reachable : State → Set where
  reachInit : Reachable initialState
  reachStep : ∀ {s s'} → Reachable s → Step s s' → Reachable s'

first≢second : First ≡ Second → ⊥
first≢second ()

invariant-implies-mutex : ∀ {state} → Invariant state → MutualExclusion state
invariant-implies-mutex {mkState p1 p2 owner} (h1 , h2) (c1 , c2) with h1 c1 | h2 c2
... | refl | eq = first≢second eq

initial-invariant : Invariant initialState
initial-invariant = (λ ()) , (λ ())

step-preserves-invariant : ∀ {s s'} → Invariant s → Step s s' → Invariant s'
step-preserves-invariant (h1 , h2) requestOne = (λ ()) , h2
step-preserves-invariant (h1 , h2) enterOne   = (λ _ → refl) , (λ c2 → impossible (h2 c2))
  where
    impossible : Nobody ≡ Second → First ≡ Second
    impossible ()
step-preserves-invariant (h1 , h2) leaveOne   = (λ ()) , (λ c2 → impossible (h2 c2))
  where
    impossible : First ≡ Second → Nobody ≡ Second
    impossible ()
step-preserves-invariant (h1 , h2) requestTwo = h1 , (λ ())
step-preserves-invariant (h1 , h2) enterTwo   = (λ c1 → impossible (h1 c1)) , (λ _ → refl)
  where
    impossible : Nobody ≡ First → Second ≡ First
    impossible ()
step-preserves-invariant (h1 , h2) leaveTwo   = (λ c1 → impossible (h1 c1)) , (λ ())
  where
    impossible : Second ≡ First → Nobody ≡ First
    impossible ()

reachable-invariant : ∀ {state} → Reachable state → Invariant state
reachable-invariant reachInit       = initial-invariant
reachable-invariant (reachStep r s) = step-preserves-invariant (reachable-invariant r) s

reachable-mutex : ∀ {state} → Reachable state → MutualExclusion state
reachable-mutex r = invariant-implies-mutex (reachable-invariant r)
