// Jsonnet's VM reclaims unreachable objects and cyclic thunks via tracing GC.
local head = {
  value: 'head',
  next: {
    value: 'middle',
    next: {
      value: 'tail',
      next: null,
    },
  },
};

// Unreachable cyclic graph is lazily allocated and reclaimed automatically.
local orphanCycle = {
  local cycle = self,
  first: { name: 'orphanA', peer: cycle.second },
  second: { name: 'orphanB', peer: cycle.first },
};

{
  tailValue: head.next.next.value,   // "tail"
}
