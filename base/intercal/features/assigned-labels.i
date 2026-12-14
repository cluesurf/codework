DO NOTE Computed COME FROM dispatches through label stored in .2
DO ,1 <- #2
DO ,1 SUB #1 <- #200
PLEASE ,1 SUB #2 <- #300
DO .1 <- #1
DO (100) NEXT
DO READ OUT .3
PLEASE .1 <- #2
DO (100) NEXT
DO READ OUT .3
DO GIVE UP
(100) PLEASE .2 <- ,1 SUB .1
(200) DO .3 <- #1
(300) DO .3 <- #2
DO COME FROM .2
PLEASE RESUME #1
