// FAUST's sequential operator (:) pipelines values left to right without nested calls.
// Signal stages replace text transforms in DSP: trim offset, scale, and clamp.
import("stdfaust.lib");

trimOffset = -(0.5);
scaleStep = *(2.0);
clampUnit = max(-1.0) : min(1.0);

normalizeSignal = trimOffset : scaleStep : clampUnit;

// 0.75 -> trimOffset (0.25) -> scaleStep (0.5) -> clampUnit (0.5)
process = 0.75 : normalizeSignal;
