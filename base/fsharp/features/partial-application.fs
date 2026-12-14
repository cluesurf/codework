let formatTag prefix text = prefix + text
let infoLog = formatTag "[info] "

printfn "%s" (infoLog "ready")
