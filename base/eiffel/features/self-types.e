deferred class NAMED
feature
    name: STRING deferred end
end

deferred class LOGGABLE
inherit
    NAMED
feature
    format_log: STRING
        do
            Result := "[" + name + "]"
        end

    self_ref: like Current
        do
            Result := Current
        end
end

class SERVICE
inherit
    LOGGABLE
create make
feature
    name: STRING
    make (a_name: STRING) do name := a_name end
end
