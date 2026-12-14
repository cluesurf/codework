base:10
addBase:{[value] value+base}

caller:{[]
  base:100
  addBase 5}

/ Resolves base from global definition (10), not caller's local (100).
caller[]   / 15
