let words = ["ant", "bear", "cat"];
let var totalLength = 0;

for word in words {
  totalLength = totalLength + word.length;
}

assert(totalLength == 10);
