define romeo = Character("Romeo")
define juliet = Character("Juliet")
default juliet_value = 0

label start:
    show romeo at left
    show juliet at right
    romeo "You are a brave proud noble hero!"
    $ juliet_value = 2 ** 3
    romeo "Speak your number, Juliet."
    juliet "[juliet_value]"
    return
