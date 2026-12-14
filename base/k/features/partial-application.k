/ Omitting an argument slot creates a first-class projection (partial application).
formatTag:{[prefix;text] prefix,text}
infoLog:formatTag["[info] ";]

infoLog "ready"   / "[info] ready"
