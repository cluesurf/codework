function extractUsd(text: string): string[] {
  return text.match(/(?<=\$)\d+(?= USD)/g) ?? []
}

console.log(extractUsd('price $45 USD or €30 EUR'))
console.log(extractUsd('price $45 CAD'))
