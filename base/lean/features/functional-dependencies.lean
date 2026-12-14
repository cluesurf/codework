class Collection (C : Type) (E : outParam Type) where
  firstElement : C → Option E

structure IntList where
  items : List Int

instance : Collection IntList Int where
  firstElement xs := xs.items.head?

-- `outParam` determines `E = Int` uniquely from `C = IntList`.
def firstItem : Option Int :=
  Collection.firstElement (IntList.mk [8, 9])
