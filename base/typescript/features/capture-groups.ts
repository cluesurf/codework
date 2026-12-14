function reformat(isoDate: string): string {
  return isoDate.replace(/(\d{4})-(\d{2})-(\d{2})/, '$2/$3/$1')
}

console.log(reformat('2026-12-13'))
console.log(reformat('1999-01-05'))
