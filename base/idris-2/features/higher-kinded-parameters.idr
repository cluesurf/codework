module HigherKindedParameters

interface Mappable (0 f : Type -> Type) where
  fmap : (a -> b) -> f a -> f b

Mappable Maybe where
  fmap _ Nothing = Nothing
  fmap fn (Just x) = Just (fn x)

incremented : Maybe Int
incremented = fmap (\x => x + 1) (Just 4)
