// OpenSCAD uses the leading $ sigil to mark dynamically scoped variables
$count = 2;
$scores = [10, 20];
$meta = [["active", 1]];

total = $count + len($scores);
echo(total, $meta); // ECHO: 4, [["active", 1]]
