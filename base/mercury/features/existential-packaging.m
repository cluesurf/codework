:- module existential_packaging.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

:- typeclass renderable(T) where [
    func render(T) = string
].

:- type text_node ---> text_node(string).
:- type number_node ---> number_node(int).

:- instance renderable(text_node) where [
    func(render/1) is render_text
].
:- instance renderable(number_node) where [
    func(render/1) is render_number
].

:- func render_text(text_node) = string.
render_text(text_node(Text)) = Text.

:- func render_number(number_node) = string.
render_number(number_node(Number)) = string.int_to_string(Number).

:- type any_renderable ---> some [T] (any_renderable(T) => renderable(T)).

:- func render_any(any_renderable) = string.
render_any(any_renderable(Item)) = render(Item).

main(!IO) :-
    Items = ['new any_renderable'(text_node("hi")), 'new any_renderable'(number_node(9))],
    Rendered = list.map(render_any, Items),
    io.write_line(Rendered, !IO).
