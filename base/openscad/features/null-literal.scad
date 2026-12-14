// OpenSCAD uses undef as its dedicated absent/null literal
nickname = undef;

function display_name(name) =
  is_undef(name) ? "guest" : name;

echo(display_name(nickname)); // ECHO: "guest"
echo(display_name(""));       // ECHO: ""
echo(display_name(0));        // ECHO: 0
