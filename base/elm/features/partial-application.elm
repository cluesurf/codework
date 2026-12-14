module PartialApplication exposing (formatTag, infoLog, sample)


formatTag : String -> String -> String
formatTag prefix message =
    prefix ++ message


infoLog : String -> String
infoLog =
    formatTag "[info] "


sample : String
sample =
    infoLog "ready"
