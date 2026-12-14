@0xa868db525f19bc36;

const pi :Float64 = 3.141592653589793;
const sampleRadius :Float64 = 2.5;
const sampleArea :Float64 = 19.634954084936208;

# IEEE-754 special float values are first-class schema literals.
const positiveInfinity :Float64 = inf;
const negativeInfinity :Float64 = -inf;
const notANumber :Float64 = nan;

interface CircleMath {
  circleArea @0 (radius :Float64) -> (area :Float64);
}
