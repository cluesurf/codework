proc runOnLocaleZero(): (int, int) {
  var localeId = -1;
  var value = 0;

  on Locales[0] {
    localeId = here.id;
    value = 2 + 2;
  }

  return (localeId, value);
}

const result = runOnLocaleZero();
assert(result == (0, 4));
writeln(result);
