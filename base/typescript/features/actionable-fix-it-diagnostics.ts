// tsc and tsserver emit TS2552 with quick-fix: Did you mean 'totalCount'?
function doubleTotal(): number {
  const totalCount = 10
  // @ts-expect-error TS2552: Cannot find name 'totalCout'. Did you mean 'totalCount'?
  return totalCout * 2
}

void doubleTotal
