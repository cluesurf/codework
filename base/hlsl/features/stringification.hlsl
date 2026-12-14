#define SHOW_EXPR_TEXT(expr) #expr
#define EVAL_EXPR(expr) (expr)

#pragma message(SHOW_EXPR_TEXT(2 + 3))
#pragma message(SHOW_EXPR_TEXT(4 * 5))

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = EVAL_EXPR(2 + 3);
    results[1] = EVAL_EXPR(4 * 5);
}
