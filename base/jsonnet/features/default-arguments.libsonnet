local greet(name, punctuation='!') =
  'Hello, ' + name + punctuation;

{
  greet:: greet,
  defaulted: greet('Ada'),        // "Hello, Ada!"
  overridden: greet('Ada', '?'),  // "Hello, Ada?"
}
