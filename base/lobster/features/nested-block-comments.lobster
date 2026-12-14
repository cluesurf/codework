// Lobster supports arbitrarily nested /* ... */ block comments
def active_value() -> int:
    /* Outer disabled branch:
       /* Inner disabled expression: return 0 */
       return -1
    */
    return 42

print(active_value())
