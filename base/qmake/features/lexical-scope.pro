base = 10

eval("defineReplace(addBase) { return(\$\$num_add(\$\$1, $$base)) }")

defineReplace(caller) {
    base = 100
    return($$addBase(5))
}

# Evaluates to 15 because addBase captured base = 10 at definition time
message($$caller())
