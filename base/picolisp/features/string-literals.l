# Quoted string with escaped double quotes and control-J newline
(let Greeting "Hello, \"world\"^J"
   (prin Greeting)
   (prinl "length: " (length Greeting)) )
(bye)
