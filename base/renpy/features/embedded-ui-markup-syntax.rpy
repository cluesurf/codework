screen user_badge(name, active=True):
    frame style "badge":
        hbox:
            text "[name]"
            if active:
                text " (active)"

label start:
    show screen user_badge("Ada", True)
    "Badge displayed."
    return
