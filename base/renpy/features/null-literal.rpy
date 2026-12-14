default nickname = None

init python:
    def display_name(nickname):
        if nickname is None:
            return "guest"
        return nickname

label start:
    $ shown = display_name(nickname)
    "Welcome, [shown]."
    return
