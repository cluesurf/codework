/* OOABL PROPERTY SET blocks run automatically on every property assignment */
CLASS Thermostat:
    DEFINE PUBLIC PROPERTY Log AS CHARACTER INITIAL "" NO-UNDO GET. PRIVATE SET.

    DEFINE PUBLIC PROPERTY TargetTemp AS INTEGER INITIAL 20 NO-UNDO
        GET.
        SET (INPUT nextTemp AS INTEGER):
            DEFINE VARIABLE entry AS CHARACTER NO-UNDO.
            entry = STRING(TargetTemp) + "->" + STRING(nextTemp).
            Log = IF Log = "" THEN entry ELSE Log + "," + entry.
            TargetTemp = nextTemp.
        END SET.
END CLASS.

DEFINE VARIABLE unit AS Thermostat NO-UNDO.
unit = NEW Thermostat().
unit:TargetTemp = 22.
unit:TargetTemp = 19.
PUT UNFORMATTED unit:Log SKIP. /* 20->22,22->19 */
