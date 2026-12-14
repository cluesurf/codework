module Subscriptions exposing (Model, Msg(..), samples, subscriptions)

import Time


type alias Model =
    { running : Bool }


type Msg
    = Tick


subscriptions : Model -> Sub Msg
subscriptions model =
    if model.running then
        Time.every 1000 (\_ -> Tick)

    else
        Sub.none


samples : ( Sub Msg, Sub Msg )
samples =
    ( subscriptions { running = True }
    , subscriptions { running = False }
    )
