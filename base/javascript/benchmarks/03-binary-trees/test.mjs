import { runBinaryTrees } from './code.mjs'

const requested = Number(process.argv[2] ?? '14')
console.log(runBinaryTrees(requested).join('\n'))
