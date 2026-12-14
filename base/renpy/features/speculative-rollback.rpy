default total = 10

label start:
    $ renpy.checkpoint()
    $ total += 5
    if total > 12:
        $ renpy.rollback(force=True, checkpoints=1)
    "Total after rollback: [total]"
    return
