DECLARE FUNCTION Grade$ (score AS INTEGER)
PRINT Grade$(95); " "; Grade$(84); " "; Grade$(72)
END

FUNCTION Grade$ (score AS INTEGER)
  SELECT CASE score
    CASE 90 TO 100
      Grade$ = "A"
    CASE 80 TO 89
      Grade$ = "B"
    CASE 0 TO 79
      Grade$ = "C"
    CASE ELSE
      Grade$ = "invalid"
  END SELECT
END FUNCTION
