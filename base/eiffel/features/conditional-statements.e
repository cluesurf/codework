class CONDITIONAL_DEMO
feature
    record_sign (n: INTEGER; log: ARRAYED_LIST [STRING])
        do
            if n > 0 then
                log.extend ("pos")
            elseif n = 0 then
                log.extend ("zero")
            else
                log.extend ("neg")
            end
        end
end
