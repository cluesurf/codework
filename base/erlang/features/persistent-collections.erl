-module(persistent_collections).
-export([derive_version/2, demo/0]).

derive_version(Items, Extra) ->
    Base = array:from_list(Items),
    Next = array:set(array:size(Base), Extra, Base),
    {array:to_list(Base), array:to_list(Next)}.

demo() ->
    derive_version([1, 2, 3], 4).
