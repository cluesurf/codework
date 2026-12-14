set -g log

function record_sign --argument-names n
    if test $n -gt 0
        set -a log "pos"
    else if test $n -eq 0
        set -a log "zero"
    else
        set -a log "neg"
    end
end

record_sign 5
record_sign 0
record_sign -3
echo $log
