using System;

static T Largest<T>(T first, T second) where T : IComparable<T> =>
    first.CompareTo(second) >= 0 ? first : second;

Console.WriteLine(Largest(7, 12));
Console.WriteLine(Largest("apple", "pear"));
// Largest(new Token(), new Token()); // CS0311: Token does not implement IComparable<Token>

readonly struct Token;
