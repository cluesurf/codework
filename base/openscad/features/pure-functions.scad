// OpenSCAD functions are statically pure expressions with no I/O or global mutation
function square_sum(a, b) = a * a + b * b;

// Attempting geometry emission or file I/O (such as import() or cube())
// inside a function declaration is rejected as a syntax error.
echo(square_sum(3, 4)); // ECHO: 25
