// Power Fx provides built-in infix operators (=, <>, &, &&, ||, in, exactin)
// Named user-defined functions are invoked in prefix position
divides(a: Number, b: Number): Boolean =
    Mod(b, a) = 0;

// Built-in word operator `in` applies in infix position between value and table
multiplesOfThree = Sequence(4, 3, 3); // [3, 6, 9, 12]
multiplesOfFive = Sequence(4, 5, 5);  // [5, 10, 15, 20]

threeDividesTwelve = divides(3, 12) && (12 in multiplesOfThree); // true
fiveDividesTwelve = divides(5, 12) && (12 in multiplesOfFive);   // false
