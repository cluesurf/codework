/ Rebinding a local name replaces both its value and dynamic type cleanly.
shadowValue:{[]
  value:"42"
  value:`I$value
  value:value*2
  value}

shadowValue[]   / 84
