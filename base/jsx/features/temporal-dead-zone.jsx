const level = 'outer'

export function readInnerWithTdz() {
  let caught = ''
  try {
    const readEarly = () => innerLevel
    readEarly()
  } catch (error) {
    caught = error.name
  }
  const innerLevel = 'inner'
  return { outer: level, caught, inner: innerLevel }
}
