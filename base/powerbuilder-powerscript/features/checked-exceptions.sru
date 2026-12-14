public function long of_read_port (string as_text) throws n_port_error;
IF NOT IsNumber(as_text) THEN
    n_port_error le_err
    le_err = CREATE n_port_error
    THROW le_err
END IF
RETURN Long(as_text)
end function

public function long of_safe_port (string as_text);
TRY
    RETURN of_read_port(as_text)
CATCH (n_port_error le_err)
    RETURN 8080
END TRY
end function
