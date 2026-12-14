script Counter
    property countValue : 10
    on add(delta)
        set my countValue to my countValue + delta
    end add
    on current()
        return my countValue
    end current
end script

tell Counter
    add(5)
    add(3)
    return current()
end tell
