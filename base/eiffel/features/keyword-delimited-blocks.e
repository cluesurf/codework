class SIGN_CLASSIFIER
feature
    classify_sign (n: INTEGER): STRING
        do
            if n > 0 then
                Result := "positive"
            elseif n < 0 then
                Result := "negative"
            else
                Result := "zero"
            end
        end
end
