function record_sign!(number::Int, log::Vector{String})::Vector{String}
    if number > 0
        push!(log, "pos")
    elseif number == 0
        push!(log, "zero")
    else
        push!(log, "neg")
    end
    return log
end

for sample in (4, 0, -9)
    println("record_sign!($sample) -> ", record_sign!(sample, String[]))
end
