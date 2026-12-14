DeclareCategory("IsSpaceObject", IsObject);
DeclareCategory("IsAsteroid", IsSpaceObject);
DeclareCategory("IsShip", IsSpaceObject);
DeclareOperation("Collide", [IsSpaceObject, IsSpaceObject]);

InstallMethod(Collide, [IsAsteroid, IsShip],
    function(a, b) return "asteroid hits ship"; end);
InstallMethod(Collide, [IsShip, IsShip],
    function(a, b) return "ships dock"; end);
InstallMethod(Collide, [IsAsteroid, IsAsteroid],
    function(a, b) return "asteroids shatter"; end);

SpaceFam := NewFamily("SpaceFam");
asteroid := Objectify(NewType(SpaceFam, IsAsteroid and IsComponentObjectRep), rec());
ship := Objectify(NewType(SpaceFam, IsShip and IsComponentObjectRep), rec());
Print(Collide(asteroid, ship), "\n");
