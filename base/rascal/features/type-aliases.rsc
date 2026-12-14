module TypeAliases

import util::Math;

alias Point2D = tuple[real, real];

real manhattan(Point2D p) = abs(p[0]) + abs(p[1]);

real sampleDistance() = manhattan(<3.0, 4.0>);
