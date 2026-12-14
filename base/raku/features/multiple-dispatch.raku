class Asteroid {}
class Ship {}

multi sub collide(Ship $, Asteroid $ --> Str)     { 'shield hit' }
multi sub collide(Asteroid $, Ship $ --> Str)     { 'shield hit' }
multi sub collide(Asteroid $, Asteroid $ --> Str) { 'bounce' }
multi sub collide(Ship $, Ship $ --> Str)         { 'dock' }

say collide(Ship.new, Asteroid.new);
say collide(Asteroid.new, Asteroid.new);
