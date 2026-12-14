module EffectCommands exposing (Effect(..), Model, Msg(..), sample, update)


type alias Model =
    { count : Int }


type Msg
    = RequestQuote


type Effect
    = NoEffect
    | FetchQuote String


update : Msg -> Model -> ( Model, Effect )
update msg model =
    case msg of
        RequestQuote ->
            ( { model | count = model.count + 1 }, FetchQuote "daily" )


sample : ( Model, Effect )
sample =
    update RequestQuote { count = 0 }
