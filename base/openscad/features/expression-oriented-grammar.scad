// Conditional expressions yield string values directly without mutable temporaries
n = 7;
label = (n % 2 == 0) ? "even" : "odd";

echo(label); // ECHO: "odd"
