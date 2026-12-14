class RECTANGLE
create
    make
feature
    width, height, area: INTEGER

    make (a_width, a_height: INTEGER)
        require
            positive_width: a_width > 0
            positive_height: a_height > 0
        do
            width := a_width
            height := a_height
            area := width * height
        ensure
            area_computed: area = width * height
        end
end
