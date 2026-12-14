# Trigger distinct actions for ERROR and WARN log records
/^ERROR/{
    s/.*/E/
    H
}
/^WARN /{
    s/^WARN /warning: /
    p
}
${
    x
    s/\n//g
    s/^/errorCount = /
    p
}
d
