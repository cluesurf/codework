enum RED, YELLOW, GREEN

function next_light(integer light)
    switch light do
        case RED then return GREEN
        case GREEN then return YELLOW
        case YELLOW then return RED
    end switch
    return RED
end function

printf(1, "%d %d %d\n", {
    next_light(RED), next_light(GREEN), next_light(YELLOW)
})
