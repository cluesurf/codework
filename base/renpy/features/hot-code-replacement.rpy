define config.autoreload = True
default count = 5
default step = 1

label handle_request:
    $ count += step
    return

label upgrade_live:
    $ step = 10
    $ renpy.reload_script()
    call handle_request
    "Updated count: [count]"
    return
