addOne:{x+1}
square:{x*x}

applyAll:{[operations;initial]
  initial{[current;operation] operation current}/operations}

applyAll[(addOne;square);3]   / 16
