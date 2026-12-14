init python:
    def format_status(name, unread_count):
        return renpy.substitute("Hello, [name] ([unread_count] unread)", locals())

label start:
    $ status = format_status("Ada", 3)
    "[status]"
    return
