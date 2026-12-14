default stage = "start"

label process(ok1=True, ok2=False):
    if not ok1:
        jump cleanup
    $ stage = "step1"
    if not ok2:
        jump cleanup
    $ stage = "done"

label cleanup:
    $ stage = stage + ":cleaned"
    "Status: [stage]"
    return
