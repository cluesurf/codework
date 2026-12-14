export function findNick(id: number): string | null {
  return id === 1 ? "ada" : null;
}

export function nickLength(id: number): number {
  const nick: string | null = findNick(id);
  if (nick === null) {
    return 0;
  }
  return nick.length;
}

console.log(nickLength(1));
console.log(nickLength(9));
