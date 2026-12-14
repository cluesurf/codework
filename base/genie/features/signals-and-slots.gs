[indent=4]

class Player : Object
    event health_changed (new_health : int)

def on_health_changed (h : int)
    print ("health=%d", h)

init
    var player = new Player ()
    player.health_changed.connect (on_health_changed)
    player.health_changed (80)
