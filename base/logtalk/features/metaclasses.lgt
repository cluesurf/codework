:- object(registry_meta).
    :- public([register/1, registered/1]).
    :- dynamic(entry/1).
    register(Name) :- asserta(entry(Name)).
    registered(Names) :- findall(N, entry(N), Rev), lists::reverse(Rev, Names).
:- end_object.

:- object(plugin_a, instantiates(registry_meta)).
    :- initialization(registry_meta::register('PluginA')).
:- end_object.

:- object(plugin_b, instantiates(registry_meta)).
    :- initialization(registry_meta::register('PluginB')).
:- end_object.
