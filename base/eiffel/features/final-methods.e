class TOKEN_ISSUER
feature
    frozen algorithm: STRING
        do
            Result := "SHA-256"
        end

    label: STRING
        do
            Result := "default"
        end
end

class CUSTOM_ISSUER
inherit
    TOKEN_ISSUER
        redefine label end
feature
    label: STRING do Result := "custom" end
end
