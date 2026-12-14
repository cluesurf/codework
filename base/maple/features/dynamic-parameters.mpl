# _Env* environment variables carry dynamic-extent bindings down the call chain.
_EnvCurrentTax := 5:

ApplyTax := proc(price::numeric)
    return price + _EnvCurrentTax;
end proc:

WithTax := proc(rate::numeric, action::procedure)
    _EnvCurrentTax := rate;
    return action();
end proc:

print(ApplyTax(100));                        # 105
print(WithTax(12, () -> ApplyTax(100)));     # 112
print(ApplyTax(100));                        # 105
