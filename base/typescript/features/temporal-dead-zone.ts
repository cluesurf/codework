const level = 'outer'

function readInner(): string {
  try {
    const early = () => innerLevel
    early()
  } catch (error) {
    return (error as Error).name
  }
  const innerLevel = 'inner'
  return innerLevel
}

console.log(level, readInner())
