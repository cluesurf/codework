/ Any binary verb in K can be called in prefix bracketed form: op[left;right].
computeScaled:{[first;second;scale]
  *[+[first;second];scale]}

computeScaled[3;4;5]   / 35
computeScaled[2;6;3]   / 24
