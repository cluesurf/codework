CREATE person:ada SET name = "Ada";
CREATE person:ben SET name = "Ben";
CREATE person:cam SET name = "Cam";
CREATE person:dee SET name = "Dee";

RELATE person:ada->manages->person:ben;
RELATE person:ben->manages->person:cam;
RELATE person:cam->manages->person:dee;

SELECT VALUE ->manages{1..}->person.name
FROM ONLY person:ada;
