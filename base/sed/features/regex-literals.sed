# First-class regex address literal matching semantic version strings
/^[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$/{
    s/.*/true/
    b done
}
s/.*/false/
:done
