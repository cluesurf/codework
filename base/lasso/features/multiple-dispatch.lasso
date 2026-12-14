<?lasso
define Asteroid => type {}
define Ship => type {}

define collide(a::Asteroid, b::Ship)::string => 'asteroid hits ship'
define collide(a::Ship, b::Asteroid)::string => 'ship evades asteroid'
define collide(a::Asteroid, b::Asteroid)::string => 'asteroids shatter'
define collide(a::Ship, b::Ship)::string => 'ships dock'

stdoutnl(collide(Asteroid, Ship))
?>
