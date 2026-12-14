escape_csv_field(value)::String = occursin(',', string(value)) ? "\"$(value)\"" : string(value)

macro csv_str(template::String)
    parts = Any[]
    position = firstindex(template)
    for found in eachmatch(r"\$([A-Za-z_][A-Za-z0-9_]*)", template)
        found.offset > position && push!(parts, template[position:prevind(template, found.offset)])
        push!(parts, :(escape_csv_field($(esc(Symbol(found.captures[1]))))))
        position = nextind(template, found.offset + lastindex(found.match) - 1)
    end
    position <= lastindex(template) && push!(parts, template[position:end])
    return :(string($(parts...)))
end

city = "Portland, OR"
zip_code = 97201
println(csv"$city,$zip_code")

city = "Bend"
zip_code = 97701
println(csv"$city,$zip_code")
