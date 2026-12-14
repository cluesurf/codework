module Csv
    format(values::Vector{String})::String = join(values, ",")
end

module Tsv
    format(values::Vector{String})::String = join(values, "\t")
end

println("Csv.format -> ", Csv.format(["a", "b"]))
println("Tsv.format -> ", repr(Tsv.format(["a", "b"])))
