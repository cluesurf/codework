#!/usr/bin/env ksh
function http_label {
    case "$1" in
        200) print "OK" ;;
        404) print "Not Found" ;;
        500) print "Server Error" ;;
        *)   print "other" ;;
    esac
}

http_label 200
http_label 404
http_label 418
