var bullet1 = instance_create_layer(0, 0, "Instances", obj_bullet);
var bullet2 = instance_create_layer(0, 0, "Instances", obj_bullet);
bullet1.move_speed = 5;
bullet2.move_speed = 10;

with (obj_bullet) {
    x += move_speed;
}

var pos1 = bullet1.x; // 5
var pos2 = bullet2.x; // 10
