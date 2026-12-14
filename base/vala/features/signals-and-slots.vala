class Player : Object {
    public signal void health_changed (int new_health);

    public void emit_health_update (int new_health) {
        health_changed (new_health);
    }
}

void on_health_changed (int health) {
    print ("health=%d\n", health);
}

void main () {
    var player = new Player ();
    player.health_changed.connect ((sender, health) => {
        on_health_changed (health);
    });
    player.emit_health_update (80);
}
