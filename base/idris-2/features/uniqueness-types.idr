module UniquenessTypes

import Data.Vect

data UniqueArray : Nat -> Type -> Type where
  MkUnique : (items : Vect n a) -> UniqueArray n a

updateSlot : (1 arr : UniqueArray n a) -> Fin n -> a -> UniqueArray n a
updateSlot (MkUnique items) index value =
  MkUnique (replaceAt index value items)

freeze : (1 arr : UniqueArray n a) -> Vect n a
freeze (MkUnique items) = items

applyUpdate : (1 arr : UniqueArray 3 Int) -> Vect 3 Int
applyUpdate arr0 =
  let 1 arr1 = updateSlot arr0 1 99
  in freeze arr1

updatedValues : Vect 3 Int
updatedValues = applyUpdate (MkUnique [10, 20, 30])
-- Reusing `arr0` after `updateSlot` is rejected at compile time.
