import vm from 'node:vm'

const source = `
  function greet(name) {
    return 'Hello, ' + name + '!'
  }
  greet('Ada')
`

const compiled = new vm.Script(source, { filename: 'hello.js' })
const bytecode = compiled.createCachedData()

const reloaded = new vm.Script(source, {
  filename: 'hello.js',
  cachedData: bytecode,
})

console.log(bytecode.byteLength > 0, !reloaded.cachedDataRejected)
console.log(reloaded.runInNewContext())
