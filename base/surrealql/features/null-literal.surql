DEFINE FUNCTION fn::display_name($nickname: option<string>) -> string {
  RETURN IF $nickname == NULL || $nickname == NONE {
    "guest"
  } ELSE {
    $nickname
  };
};

LET $nickname: option<string> = NULL;
RETURN {
  absent: fn::display_name($nickname),
  empty: fn::display_name(""),
};
