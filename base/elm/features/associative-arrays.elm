module AssociativeArrays exposing (lookupUpdatedScore, samples)

import Dict exposing (Dict)


updatedScores : Dict String Int
updatedScores =
    Dict.fromList
        [ ( "ada", 95 )
        , ( "lin", 88 )
        , ( "sam", 91 )
        ]
        |> Dict.insert "lin" 92


lookupUpdatedScore : String -> Maybe Int
lookupUpdatedScore name =
    Dict.get name updatedScores


samples : ( Maybe Int, Maybe Int )
samples =
    ( lookupUpdatedScore "lin"
    , lookupUpdatedScore "ada"
    )
