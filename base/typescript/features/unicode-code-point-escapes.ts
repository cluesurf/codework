const badge: string = '\u{03BB} \u{1F680}'
const scalars = Array.from(badge, ch => ch.codePointAt(0))

console.log(badge)
console.log(scalars)
