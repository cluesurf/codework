import { runBinaryTrees } from './code.ts'

const requested = Number(process.argv[2] ?? '14')
console.log(runBinaryTrees(requested).join('\n'))
