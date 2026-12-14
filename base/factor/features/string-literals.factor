USING: io kernel prettyprint sequences ;
IN: string-literals

CONSTANT: greeting "Hello, \"world\"\n"

greeting write              ! Hello, "world" followed by newline
greeting length .           ! 15
greeting last CHAR: \n = .  ! t
