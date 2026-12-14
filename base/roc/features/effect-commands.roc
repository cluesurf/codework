module [Model, Msg, Command, update]

Model : { count : U64 }
Msg : [RequestQuote]
Command : [FetchQuote Str, NoCommand]

# Pure transition returns the updated model alongside a declarative command
# value for the platform host to execute outside pure application code.
update : Model, Msg -> (Model, Command)
update = |model, msg|
    when msg is
        RequestQuote ->
            ({ model & count: model.count + 1 }, FetchQuote("daily"))

expect update({ count: 0 }, RequestQuote) == ({ count: 1 }, FetchQuote("daily"))
