%code requires {
typedef enum { SHAPE_CIRCLE, SHAPE_RECT } ShapeTag;
typedef struct {
    ShapeTag tag;
    union { double r; struct { double w, h; } rect; } as;
} Shape;
}
%code {
static double area(Shape s) {
    if (s.tag == SHAPE_CIRCLE) return 3.141592653589793 * s.as.r * s.as.r;
    return s.as.rect.w * s.as.rect.h;
}
}
%union { double d; Shape shape; }
%token <d> NUM
%token CIRCLE RECT
%nterm <d> result
%%
result : CIRCLE NUM   { Shape s = { SHAPE_CIRCLE, .as.r = $2 }; $$ = area(s); }
       | RECT NUM NUM { Shape s = { SHAPE_RECT, .as.rect = { $2, $3 } }; $$ = area(s); }
       ;
%%
