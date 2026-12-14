integer call_counter = 0

function get_index()
    call_counter += 1
    return 2
end function

function bump_slot(sequence counts)
    counts[get_index()] += 5
    return counts
end function

sequence updated = bump_slot({10, 20, 30})
printf(1, "Slot2=%d Calls=%d\n", {updated[2], call_counter})
