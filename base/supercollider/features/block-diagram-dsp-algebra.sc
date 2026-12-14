(
// One-pole feedback DSP graph: y[n] = x[n] + 0.5 * y[n-1]
var state = 0.0, response;
SynthDef(\onePole, { |out = 0|
    var sig = Impulse.ar(0) + (LocalIn.ar(1) * 0.5);
    LocalOut.ar(sig);
    Out.ar(out, sig);
});
response = [1.0, 0.0, 0.0, 0.0].collect({ |x| state = x + (0.5 * state) });
response.postln; // [1.0, 0.5, 0.25, 0.125]
)
