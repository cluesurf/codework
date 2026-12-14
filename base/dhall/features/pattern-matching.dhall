-- Classify numeric bands into a tagged union and match exhaustively via merge.
let Band = < Perfect | Strong | Passing | Retry >

let geq
    : Natural -> Natural -> Bool
    = \(a : Natural) -> \(b : Natural) -> Natural/isZero (Natural/subtract a b)

let toBand
    : Natural -> Band
    = \(score : Natural) ->
        if    geq score 100
        then  Band.Perfect
        else  if geq score 80
        then  Band.Strong
        else  if geq score 60
        then  Band.Passing
        else  Band.Retry

let classifyScore
    : Natural -> Text
    = \(score : Natural) ->
        merge
          { Perfect = "perfect"
          , Strong = "strong"
          , Passing = "passing"
          , Retry = "retry"
          }
          (toBand score)

let _ = assert : classifyScore 100 === "perfect"

let _ = assert : classifyScore 88 === "strong"

let _ = assert : classifyScore 65 === "passing"

let _ = assert : classifyScore 42 === "retry"

in  classifyScore
