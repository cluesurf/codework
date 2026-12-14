function int sumSlice(list(int) items) {
  List.fold((x, acc -> acc + x), items, 0)
}

values = Mutable.make([10, 20, 30]);
snapshot = values.get();
total = sumSlice(snapshot);
values.set(List.append(snapshot, [total]));
println("sum={total}, count={List.length(values.get())}");
