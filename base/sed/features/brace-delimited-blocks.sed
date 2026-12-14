# Clamp integer input to [10, 50] using brace-delimited command blocks
/^-/{ 
    s/.*/10/
    b done
}
/^[0-9]$/{
    s/.*/10/
    b done
}
/^5[1-9]$/{
    s/.*/50/
    b done
}
/^[6-9][0-9]$/{
    s/.*/50/
}
:done
