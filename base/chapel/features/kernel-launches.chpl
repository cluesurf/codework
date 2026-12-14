use GPU;

proc scaleArray(ref data: [] int, factor: int) {
  on here.gpus[0] {
    var devData = data;
    @assertOnGpu
    @gpu.blockSize(4)
    foreach i in devData.domain {
      devData[i] *= factor;
    }
    data = devData;
  }
}

var values = [1, 2, 3, 4, 5, 6, 7, 8];
scaleArray(values, 3);
assert(values[0] == 3 && values[7] == 24);
writeln(values);
