-module(literal_patterns).
-export([http_label/1]).

http_label(200) -> "ok";
http_label(404) -> "not_found";
http_label(500) -> "server_error";
http_label(_) -> "other".
