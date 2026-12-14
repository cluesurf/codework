/* Reachable string chain survives while unreferenced strings are reclaimed */
DECLARE (HEAD, MIDDLE, TAIL, ORPHAN) CHARACTER;
TAIL = 'tail';
MIDDLE = 'middle->' || TAIL;
HEAD = 'head->' || MIDDLE;

ORPHAN = 'orphanA' || 'orphanB';
ORPHAN = '';
CALL COMPACTIFY;
OUTPUT = HEAD;
EOF
