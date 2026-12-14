/ `!n` generates 0..n-1; scale and shift to construct any stepped progression.
sumEvenRange:{[start;stop;step]
  values:start+step*!1+_(stop-start)%step
  +/values}

sumEvenRange[2;10;2]   / 30 (2 4 6 8 10)
