-- Run the official linter: dhall lint --inplace official-static-linter.dhall
-- Reports and removes the unused binding `temp` and simplifies `flag == True`.
let checkFlag
    : Bool -> Bool
    = \(flag : Bool) ->
        let temp = 5
        in  flag == True

let _ = assert : checkFlag True === True

let _ = assert : checkFlag False === False

in  checkFlag
