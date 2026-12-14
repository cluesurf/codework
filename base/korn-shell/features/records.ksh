#!/usr/bin/env ksh
typeset -r -C book=(
    title="SICP"
    pages=657
)
printf '%s (%d pages)\n' "${book.title}" "${book.pages}"
