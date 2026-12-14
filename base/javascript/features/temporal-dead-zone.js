const level = 'outer'

function readInner() {
  let caught = ''
  try {
    const readBeforeInit = () => innerLevel
    readBeforeInit()
  } catch (error) {
    caught = error.name
  }
  const innerLevel = 'inner'
  return [caught, innerLevel]
}

console.log(level, readInner())
