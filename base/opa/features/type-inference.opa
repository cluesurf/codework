numbers = [1, 2, 3];
doubled = List.map(function(n) { n * 2 }, numbers);
total = List.fold(function(n, acc) { acc + n }, doubled, 0);

println("{total}");
