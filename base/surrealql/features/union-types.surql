DEFINE FUNCTION fn::format_id($id: int | string) -> string {
  RETURN IF type::is::int($id) {
    string::concat("#", <string>$id)
  } ELSE {
    string::concat("@", $id)
  };
};

RETURN {
  numeric: fn::format_id(42),
  handle: fn::format_id("ada"),
};
