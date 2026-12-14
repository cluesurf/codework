export function blockScopeDemo(): Array<i32> {
  const total: i32 = 10;
  let innerTotal: i32 = 0;

  {
    const total: i32 = 25;
    innerTotal = total;
  }

  return [innerTotal, total];
}

const pair = blockScopeDemo();
assert(pair[0] == 25 && pair[1] == 10);
