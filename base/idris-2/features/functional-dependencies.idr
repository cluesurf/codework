module FunctionalDependencies

interface Collection container element | container where
  firstElement : container -> Maybe element

record IntList where
  constructor MkIntList
  items : List Int

Collection IntList Int where
  firstElement (MkIntList (x :: _)) = Just x
  firstElement (MkIntList []) = Nothing

firstItem : Maybe Int
firstItem = firstElement (MkIntList [8, 9])
