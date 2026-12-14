export function blockScopeDemo(): [number, number] {
  const total: number = 10;
  let innerTotal: number = 0;
  {
    const total: number = 25;
    innerTotal = total;
  }
  return [innerTotal, total];
}

console.log(blockScopeDemo());
