// Filter even integers in 1..10 and square each retained element
evens_squared = [for (x = [1 : 10]) if (x % 2 == 0) x * x];

echo(evens_squared); // ECHO: [4, 16, 36, 64, 100]
