def make_dog():
    return struct(speak = lambda: "woof")

def make_robot():
    return struct(speak = lambda: "beep")

def announce(speaker):
    return speaker.speak()

print(announce(make_dog()))    # woof
print(announce(make_robot()))  # beep
