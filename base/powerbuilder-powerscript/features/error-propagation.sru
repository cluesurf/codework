public function long of_parse_port (string as_raw) throws n_port_error;
if NOT IsNumber(as_raw) THEN
    n_port_error le_bad
    le_bad = CREATE n_port_error
    le_bad.SetMessage("invalid port: " + as_raw)
    THROW le_bad
END IF
RETURN Long(as_raw)
end function

public function long of_check_privileged (long al_port) throws n_port_error;
IF al_port < 1024 THEN
    n_port_error le_priv
    le_priv = CREATE n_port_error
    le_priv.SetMessage("privileged port")
    THROW le_priv
END IF
RETURN al_port
end function

public function long of_open_port (string as_raw) throws n_port_error;
RETURN of_check_privileged(of_parse_port(as_raw))
end function
