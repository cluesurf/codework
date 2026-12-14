(
var data = [10, 20, 30, 40];
var mask = [true, false, true, false];
var sampled = data.select({ |val, i| mask[i] });
var last = nil;
var held = data.collect({ |val, i|
    if (mask[i]) { last = val };
    last
});
[sampled, held].postln;
)
