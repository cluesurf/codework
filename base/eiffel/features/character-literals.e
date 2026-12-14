class CHARACTER_LITERAL_DEMO
feature
    code_points: TUPLE [letter_code: NATURAL_32; omega_code: NATURAL_32]
        local
            letter: CHARACTER_8
            omega: CHARACTER_32
        do
            letter := 'A'
            omega := {CHARACTER_32} '%/937/'
            Result := [letter.natural_32_code, omega.natural_32_code]
        end
end
