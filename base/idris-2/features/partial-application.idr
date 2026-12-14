module PartialApplication

formatTag : String -> String -> String
formatTag tagPrefix text = tagPrefix ++ text

infoLog : String -> String
infoLog = formatTag "[info] "

message : String
message = infoLog "ready"
