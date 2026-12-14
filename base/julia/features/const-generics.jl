struct FixedVec{N, T}
    elements::NTuple{N, T}
end

Base.length(::FixedVec{N}) where {N} = N

function head(vector::FixedVec{N, T})::T where {N, T}
    N > 0 || throw(BoundsError(vector, 1))
    return vector.elements[1]
end

sample = FixedVec{3, Int}((1, 2, 3))
println("length -> ", length(sample), ", head -> ", head(sample), ", isbits -> ", isbitstype(typeof(sample)))
