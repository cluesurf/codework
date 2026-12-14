module [Printable, NumItem, FlagItem, format_pair]

Printable implements
    render : a -> Str where a implements Printable

render_num : NumItem -> Str
render_num = |@NumItem(n)| Num.to_str(n)

render_flag : FlagItem -> Str
render_flag = |@FlagItem(flag)| if flag then "true" else "false"

NumItem := I64 implements [Printable { render: render_num }]
FlagItem := Bool implements [Printable { render: render_flag }]

format_pair : a, b -> Str where a implements Printable, b implements Printable
format_pair = |left, right|
    "$(render(left)), $(render(right))"

expect format_pair(@NumItem(7), @FlagItem(Bool.true)) == "7, true"
