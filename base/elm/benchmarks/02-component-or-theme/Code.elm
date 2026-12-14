module Code exposing (Model, Msg(..), RunEntry, RunStatus(..), Theme(..), renderPanel, themeTokens, update)


type Theme
    = Light
    | Dark


type RunStatus
    = Pass
    | Fail
    | Empty


type alias RunEntry =
    { language : String
    , medianMicroseconds : Int
    , status : RunStatus
    }


type alias Model =
    { runs : List RunEntry
    , theme : Theme
    }


type Msg
    = SetTheme Theme
    | ReplaceRuns (List RunEntry)


type alias ThemeTokens =
    { surfaceBackground : String
    , surfaceSubtle : String
    , inkPrimary : String
    }


update : Msg -> Model -> Model
update message model =
    case message of
        SetTheme nextTheme ->
            { model | theme = nextTheme }

        ReplaceRuns nextRuns ->
            { model | runs = nextRuns }


themeTokens : Theme -> ThemeTokens
themeTokens theme =
    case theme of
        Light ->
            { surfaceBackground = "#ffffff"
            , surfaceSubtle = "#f4f4f5"
            , inkPrimary = "#18181b"
            }

        Dark ->
            { surfaceBackground = "#09090b"
            , surfaceSubtle = "#18181b"
            , inkPrimary = "#fafafa"
            }


statusLabel : RunStatus -> String
statusLabel status =
    case status of
        Pass ->
            "pass"

        Fail ->
            "fail"

        Empty ->
            "empty"


themeLabel : Theme -> String
themeLabel theme =
    case theme of
        Light ->
            "light"

        Dark ->
            "dark"


renderStatusBadge : RunStatus -> String
renderStatusBadge status =
    let
        label =
            statusLabel status
    in
    "<span class=\"status-badge\" data-status=\"" ++ label ++ "\">" ++ label ++ "</span>"


renderRunItem : RunEntry -> String
renderRunItem run =
    "<div class=\"run-item\"><span>"
        ++ run.language
        ++ "</span><span class=\"numeric\">"
        ++ String.fromInt run.medianMicroseconds
        ++ " us</span>"
        ++ renderStatusBadge run.status
        ++ "</div>"


renderPanel : Model -> String
renderPanel model =
    let
        tokens =
            themeTokens model.theme

        ( stateName, body ) =
            case model.runs of
                [] ->
                    ( "empty"
                    , "<div class=\"empty-state\"><span>No benchmark runs recorded</span>"
                        ++ renderStatusBadge Empty
                        ++ "</div>"
                    )

                entries ->
                    ( "populated"
                    , entries |> List.map renderRunItem |> String.concat
                    )
    in
    "<section class=\"run-panel\" data-theme=\""
        ++ themeLabel model.theme
        ++ "\" data-state=\""
        ++ stateName
        ++ "\" style=\"background:"
        ++ tokens.surfaceBackground
        ++ ";color:"
        ++ tokens.inkPrimary
        ++ "\">"
        ++ body
        ++ "</section>"
