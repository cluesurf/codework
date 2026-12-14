#!/usr/bin/env ksh
function classify_score {
    case "$1" in
        100)       print "perfect" ;;
        [89][0-9]) print "strong" ;;
        [67][0-9]) print "passing" ;;
        *)         print "retry" ;;
    esac
}

classify_score 100
classify_score 88
classify_score 65
classify_score 42
