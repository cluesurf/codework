DEFINE FUNCTION fn::find_nick($id: int) -> option<string> {
  RETURN IF $id == 1 { "ada" } ELSE { NONE };
};

DEFINE FUNCTION fn::nick_length($id: int) -> int {
  LET $nick = fn::find_nick($id);
  RETURN IF $nick != NONE { string::len($nick) } ELSE { 0 };
};

RETURN [fn::nick_length(1), fn::nick_length(9)];
