findNick:{[id]
  $[id=1; "ada"; (::)]}

nickLength:{[id]
  nick:findNick id
  $[nick~(::); 0; #nick]}

nickLength 1   / 3
nickLength 9   / 0
