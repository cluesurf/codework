module WildcardPatterns

int middle(<_, int y, _>) = y;

int demoMiddle() = middle(<10, 20, 30>);
