// ES modules support cyclic imports across even.ts and odd.ts.
// Namespaces show the same mutually recursive module calls in one file.
export namespace Even {
  export function isEven(n: number): boolean {
    return n === 0 ? true : Odd.isOdd(Math.abs(n) - 1)
  }
}

export namespace Odd {
  export function isOdd(n: number): boolean {
    return n === 0 ? false : Even.isEven(Math.abs(n) - 1)
  }
}

console.log(Even.isEven(4))
console.log(Odd.isOdd(4))
console.log(Odd.isOdd(7))
