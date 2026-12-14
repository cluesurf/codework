module Test exposing (suite)

import Code exposing (Model, Msg(..), RunStatus(..), Theme(..), renderPanel, update)
import Expect
import Test exposing (Test, describe, test)


suite : Test
suite =
    describe "02-component-or-theme"
        [ test "renders empty light panel by default" <|
            \_ ->
                let
                    html =
                        renderPanel { runs = [], theme = Light }
                in
                Expect.all
                    [ \output -> Expect.equal True (String.contains "data-theme=\"light\"" output)
                    , \output -> Expect.equal True (String.contains "data-state=\"empty\"" output)
                    , \output -> Expect.equal True (String.contains "data-status=\"empty\"" output)
                    ]
                    html
        , test "updates to populated dark panel" <|
            \_ ->
                let
                    nextModel =
                        { runs = [], theme = Light }
                            |> update (SetTheme Dark)
                            |> update (ReplaceRuns [ { language = "Elm", medianMicroseconds = 1200, status = Pass } ])

                    html =
                        renderPanel nextModel
                in
                Expect.all
                    [ \output -> Expect.equal True (String.contains "data-theme=\"dark\"" output)
                    , \output -> Expect.equal True (String.contains "data-state=\"populated\"" output)
                    , \output -> Expect.equal True (String.contains "1200 us" output)
                    , \output -> Expect.equal True (String.contains "data-status=\"pass\"" output)
                    ]
                    html
        ]
