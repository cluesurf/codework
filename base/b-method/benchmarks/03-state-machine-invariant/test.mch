MACHINE test

INCLUDES code

ASSERTIONS
    not(loc1 = cs & loc2 = cs);
    turn : {1, 2}

OPERATIONS
    step_request1 = BEGIN request1 END;
    step_enter1 = BEGIN enter1 END;
    step_exit1 = BEGIN exit1 END;
    step_request2 = BEGIN request2 END;
    step_enter2 = BEGIN enter2 END;
    step_exit2 = BEGIN exit2 END

END
