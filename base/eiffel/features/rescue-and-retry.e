class RESCUE_RETRY_DEMO
inherit
    EXCEPTIONS
feature
    fetch_with_retry (fail_once: BOOLEAN): INTEGER
        local
            attempts: INTEGER
        do
            if fail_once and attempts = 0 then
                raise ("transient_failure")
            end
            Result := attempts
        rescue
            attempts := attempts + 1
            retry
        end
end
