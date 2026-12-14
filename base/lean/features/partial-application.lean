def formatTag (tagPrefix text : String) : String :=
  tagPrefix ++ text

def infoLog : String → String :=
  formatTag "[info] "

def message : String :=
  infoLog "ready"
