public function long of_parse_positive (string as_text) throws runtimeerror;
long ll_value = Long(as_text)
IF ll_value <= 0 THEN
    runtimeerror le_err
    le_err = CREATE runtimeerror
    le_err.SetMessage("non-positive value")
    THROW le_err
END IF
RETURN ll_value
end function

public function long of_try_positive (string as_text);
TRY
    RETURN of_parse_positive(as_text)
CATCH (runtimeerror le_err)
    RETURN 0
END TRY
end function
