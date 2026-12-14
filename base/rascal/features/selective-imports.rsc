module SelectiveImports

import stats;

// Expose only min and max via qualified aliases while leaving stats::abs out of local scope
int(int, int) minVal = stats::min;
int(int, int) maxVal = stats::max;

int pickSmaller() = minVal(3, 7);
