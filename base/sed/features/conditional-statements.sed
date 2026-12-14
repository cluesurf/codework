# Emulate if / else if / else with address matches and branch-to-end
/^-/{ 
    s/.*/neg/
    b done
}
/^0$/{
    s/.*/zero/
    b done
}
s/.*/pos/
:done
