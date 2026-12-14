// String literals in FAUST hold metadata, imports, UI labels, and foreign headers.
declare name "string-literals";
declare greeting "Hello, \"world\"\n";

import("stdfaust.lib");

// UI control labels accept double-quoted string literals with escape sequences
gain = hslider("Hello, \"world\" gain", 0.5, 0.0, 1.0, 0.01);

process = *(gain);
