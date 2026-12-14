-- Run 100 generated fuzz trials with automatic shrinking via elm-test:
--   elm-test --fuzz=100
module PropertyBasedTesting exposing (reverseInvolutive)

import Expect
import Fuzz
import Test exposing (Test)


reverseInvolutive : Test
reverseInvolutive =
    Test.fuzz (Fuzz.list Fuzz.int) "reversing twice returns the original list" <|
        \items ->
            items
                |> List.reverse
                |> List.reverse
                |> Expect.equal items
