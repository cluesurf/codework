export function blockScopeDemo(): [number, number] {
  const total = 10;
  let innerTotal = 0;

  {
    const total = 25;
    innerTotal = total;
  }

  return [innerTotal, total];
}

console.log(blockScopeDemo());
