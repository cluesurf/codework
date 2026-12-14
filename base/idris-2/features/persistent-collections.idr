module PersistentCollections

deriveVersion : SnocList Int -> Int -> (List Int, List Int)
deriveVersion base extra =
  let next = base :< extra
  in (base <>> [], next <>> [])

versions : (List Int, List Int)
versions = deriveVersion (Lin :< 1 :< 2 :< 3) 4
