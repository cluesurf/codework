// Block-diagram algebra: sequential (:), recursive feedback (~), and split (<:).
// Unit impulse emits [1.0, 0.0, 0.0, 0.0, ...] starting at sample 0.
impulse = 1.0 - 1.0';

// One-pole recursive low-pass filter: y[n] = x[n] + 0.5 * y[n - 1]
onePole = _ : (+ ~ *(0.5));

// Impulse response yields [1.0, 0.5, 0.25, 0.125, ...] split to stereo
process = impulse : onePole <: _, _;
