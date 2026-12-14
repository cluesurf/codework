let formatTag = (prefix: string, text: string): string => prefix ++ text

let infoLog = formatTag("[info] ", _)

let line = infoLog("ready")
assert(line == "[info] ready")
Console.log(line)
