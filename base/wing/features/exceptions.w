let parsePositive = (text: str): num => {
  let value = num.fromStr(text);
  if value <= 0 {
    throw "input must be positive";
  }
  return value;
};

let safeParse = (text: str): num => {
  try {
    return parsePositive(text);
  } catch {
    return 0;
  }
};

assert(safeParse("-4") == 0);
assert(safeParse("12") == 12);
