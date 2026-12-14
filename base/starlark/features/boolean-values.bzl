IS_READY = True
HAS_ERROR = False

CAN_RUN = IS_READY and not HAS_ERROR
FAILED = (not IS_READY) or HAS_ERROR
FALSE_OR_CMP = False or (3 > 5)
IS_BOOL_TYPE = type(True) == "bool" and type(1) != "bool"

print(CAN_RUN, FAILED, FALSE_OR_CMP, IS_BOOL_TYPE)  # True False False True
