deferred class SHAPE
feature
    area: REAL_64 deferred end

    summary: STRING
        do
            Result := "area=" + area.out
        end
end

class RECTANGLE
inherit SHAPE
create make
feature
    width, height: REAL_64
    make (w, h: REAL_64) do width := w; height := h end
    area: REAL_64 do Result := width * height end
end
