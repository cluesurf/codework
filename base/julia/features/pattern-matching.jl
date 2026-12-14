using MLStyle

function classify_score(score::Int)::String
    return @match score begin
        100 => "perfect"
        value && if 80 <= value <= 99 end => "strong"
        value && if 60 <= value <= 79 end => "passing"
        _ => "retry"
    end
end

for sample in (100, 88, 65, 42)
    println("classify_score($sample) -> ", classify_score(sample))
end
