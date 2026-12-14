/* Fixed-extent arrays enforce 1-based bounds checks at runtime */
BLOCK-LEVEL ON ERROR UNDO, THROW.

FUNCTION readAt RETURNS INTEGER (INPUT nums AS INTEGER EXTENT 3, INPUT idx AS INTEGER):
    RETURN nums[idx].
END FUNCTION.

DEFINE VARIABLE nums AS INTEGER EXTENT 3 INITIAL [10, 20, 30] NO-UNDO.

PUT UNFORMATTED "valid=" STRING(readAt(nums, 3)) SKIP. /* 30 */
DO:
    PUT UNFORMATTED STRING(readAt(nums, 5)) SKIP.
    CATCH err AS Progress.Lang.SysError:
        PUT UNFORMATTED "bounds error: " err:GetMessage(1) SKIP.
    END CATCH.
END.
