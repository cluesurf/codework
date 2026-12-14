{-# LANGUAGE DataKinds, TypeOperators, TypeFamilies #-}
import Data.Type.Equality ((:~:)(Refl))
import GHC.TypeLits (type (+))

type family Append (xs :: [k]) (ys :: [k]) :: [k] where
  Append '[] ys = ys
  Append (x ': xs) ys = x ': Append xs ys

addProof :: (2 + 3) :~: 5
addProof = Refl

appendProof :: Append '[1, 2] '[3] :~: '[1, 2, 3]
appendProof = Refl
