% json_formatter.pl exports render/2 returning "7" for 7.
% yaml_formatter.pl exports render/2 returning "7\n" for 7.
format_value(Kind, Value, Output) :-
    (   Kind == "json" -> Module = json_formatter
    ;   Kind == "yaml" -> Module = yaml_formatter
    ),
    use_module(Module, []),
    Module:render(Value, Output).

main :-
    format_value("json", 7, JsonOut),
    format_value("yaml", 7, YamlOut),
    JsonOut == "7",
    YamlOut == "7\n",
    format('json=~q yaml=~q~n', [JsonOut, YamlOut]).
