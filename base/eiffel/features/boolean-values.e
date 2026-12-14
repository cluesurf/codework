class BOOLEAN_DEMO
feature
    evaluate_flags: TUPLE [can_run: BOOLEAN; has_problem: BOOLEAN]
        local
            is_ready, has_error: BOOLEAN
        do
            is_ready := True
            has_error := False
            -- INTEGER 1 is rejected wherever BOOLEAN is required.
            Result := [is_ready and not has_error, (not is_ready) or has_error]
        end
end
