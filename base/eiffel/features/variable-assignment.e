class VARIABLE_ASSIGNMENT_DEMO
feature
    final_score: INTEGER
        local
            score: INTEGER
        do
            score := 10
            score := score + 15
            score := 40
            Result := score
        end
end
