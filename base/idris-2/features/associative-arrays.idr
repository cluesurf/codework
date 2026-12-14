module AssociativeArrays

import Data.SortedMap

scores : SortedMap String Int
scores = fromList [("ada", 95), ("lin", 88), ("sam", 91)]

updatedScores : SortedMap String Int
updatedScores = insert "lin" 92 scores

lookupUpdatedScore : String -> Maybe Int
lookupUpdatedScore name = lookup name updatedScores

linScore : Maybe Int
linScore = lookupUpdatedScore "lin"

adaScore : Maybe Int
adaScore = lookupUpdatedScore "ada"
