default session_counter = 0

label start:
    $ session_counter = 42
    $ renpy.save("snapshot-1", extra_info="checkpoint")
    $ session_counter = 0
    $ renpy.load("snapshot-1")
    "Restored session_counter: [session_counter]"
    return
