class COUNTER_BUMP
feature
    bump (counter: COUNTER; delta: INTEGER)
        require
            non_negative_delta: delta >= 0
        do
            counter.add (delta)
        ensure
            bumped: counter.value = old counter.value + delta
        end
end
