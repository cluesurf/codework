# Roc platforms define the native C-ABI host entry point via `provides`,
# laying out scalar arguments and returns to match the host C calling convention.
platform "math-host"
    requires {} { add_integers : I32, I32 -> I32 }
    exposes []
    packages {}
    imports []
    provides [add_integers_for_host]

add_integers_for_host : I32, I32 -> I32
add_integers_for_host = |left, right|
    add_integers(left, right)
