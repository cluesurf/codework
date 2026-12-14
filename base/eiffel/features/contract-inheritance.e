class POSITIVE_QUEUE
feature
    size: INTEGER
    push (x: INTEGER)
        require
            strictly_positive: x > 0
        do
            size := size + 1
        ensure
            grew_by_one: size = old size + 1
        end
end

class ZERO_QUEUE
inherit POSITIVE_QUEUE redefine push end
feature
    push (x: INTEGER)
        require else
            allow_zero: x >= 0
        do
            size := size + 1
        ensure then
            non_empty: size >= 1
        end
end
