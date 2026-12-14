#!/usr/bin/env -S sed -nf
# Ignore leading shebang line and emit ok once
1{
    i\
ok
    q
}
