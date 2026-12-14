#import <Foundation/Foundation.h>
#include <ctype.h>
#include <math.h>
#include <stdlib.h>
#include <string.h>

#if defined(__has_feature) && __has_feature(objc_arc)
#define OBJC_ARC_ENABLED 1
#define OBJC_AUTORELEASE(x) (x)
#define OBJC_RELEASE(x) ((void)0)
#define OBJC_POOL_BEGIN @autoreleasepool {
#define OBJC_POOL_END }
#else
#define OBJC_ARC_ENABLED 0
#define OBJC_AUTORELEASE(x) [(x) autorelease]
#define OBJC_RELEASE(x) [(x) release]
#define OBJC_POOL_BEGIN { NSAutoreleasePool *_objc_pool = [[NSAutoreleasePool alloc] init];
#define OBJC_POOL_END [_objc_pool drain]; }
#endif

typedef enum {
    ExprKindNum,
    ExprKindVar,
    ExprKindNeg,
    ExprKindBin,
    ExprKindLet,
    ExprKindCall
} ExprKind;

typedef enum {
    BinOpAdd,
    BinOpSub,
    BinOpMul,
    BinOpDiv
} BinOp;

typedef enum {
    EvalErrorNone = 0,
    EvalErrorSyntax,
    EvalErrorUnboundVar,
    EvalErrorUnknownFn,
    EvalErrorArity,
    EvalErrorDivZero
} EvalError;

static const char *errorTag(EvalError err) {
    switch (err) {
        case EvalErrorSyntax: return "syntax_error";
        case EvalErrorUnboundVar: return "unbound_variable";
        case EvalErrorUnknownFn: return "unknown_function";
        case EvalErrorArity: return "arity_mismatch";
        case EvalErrorDivZero: return "division_by_zero";
        default: return "syntax_error";
    }
}

@interface ExprNode : NSObject {
    ExprKind _kind;
    double _num;
    NSString *_name;
    BinOp _op;
    ExprNode *_left;
    ExprNode *_right;
    NSArray *_args;
}
@property (nonatomic, assign) ExprKind kind;
@property (nonatomic, assign) double num;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, assign) BinOp op;
@property (nonatomic, retain) ExprNode *left;
@property (nonatomic, retain) ExprNode *right;
@property (nonatomic, copy) NSArray *args;
@end

@implementation ExprNode
@synthesize kind = _kind;
@synthesize num = _num;
@synthesize name = _name;
@synthesize op = _op;
@synthesize left = _left;
@synthesize right = _right;
@synthesize args = _args;

#if !OBJC_ARC_ENABLED
- (void)dealloc {
    [_name release];
    [_left release];
    [_right release];
    [_args release];
    [super dealloc];
}
#endif
@end

@interface EnvBinding : NSObject {
    NSString *_name;
    double _value;
}
@property (nonatomic, copy) NSString *name;
@property (nonatomic, assign) double value;
@end

@implementation EnvBinding
@synthesize name = _name;
@synthesize value = _value;

#if !OBJC_ARC_ENABLED
- (void)dealloc {
    [_name release];
    [super dealloc];
}
#endif
@end

static BOOL isIdentToken(NSString *tok) {
    NSUInteger len = tok.length;
    if (len == 0) {
        return NO;
    }
    unichar first = [tok characterAtIndex:0];
    if (!((first >= 'A' && first <= 'Z') || (first >= 'a' && first <= 'z') || first == '_')) {
        return NO;
    }
    for (NSUInteger i = 1; i < len; i++) {
        unichar c = [tok characterAtIndex:i];
        BOOL ok = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_';
        if (!ok) {
            return NO;
        }
    }
    return YES;
}

static BOOL isNumberToken(NSString *tok) {
    NSUInteger len = tok.length;
    if (len == 0) {
        return NO;
    }
    NSUInteger i = 0;
    if ([tok characterAtIndex:0] == '-') {
        i = 1;
        if (i >= len) {
            return NO;
        }
    }
    NSUInteger intDigits = 0;
    while (i < len) {
        unichar c = [tok characterAtIndex:i];
        if (c >= '0' && c <= '9') {
            intDigits++;
            i++;
        } else {
            break;
        }
    }
    if (intDigits == 0) {
        return NO;
    }
    if (i == len) {
        return YES;
    }
    if ([tok characterAtIndex:i] != '.') {
        return NO;
    }
    i++;
    NSUInteger fracDigits = 0;
    while (i < len) {
        unichar c = [tok characterAtIndex:i];
        if (c >= '0' && c <= '9') {
            fracDigits++;
            i++;
        } else {
            break;
        }
    }
    return fracDigits > 0 && i == len;
}

static NSArray *tokenizeLine(NSString *line) {
    NSMutableArray *tokens = [NSMutableArray array];
    NSData *utf8 = [line dataUsingEncoding:NSUTF8StringEncoding];
    const uint8_t *bytes = (const uint8_t *)utf8.bytes;
    NSUInteger len = utf8.length;
    NSUInteger i = 0;

    while (i < len) {
        uint8_t ch = bytes[i];
        if (isspace(ch)) {
            i++;
            continue;
        }
        if (ch == '(' || ch == ')') {
            [tokens addObject:ch == '(' ? @"(" : @")"];
            i++;
            continue;
        }
        NSUInteger start = i;
        while (i < len && !isspace(bytes[i]) && bytes[i] != '(' && bytes[i] != ')') {
            i++;
        }
        NSString *tok = [[NSString alloc] initWithBytes:bytes + start
                                                 length:i - start
                                               encoding:NSUTF8StringEncoding];
        if (!tok) {
            return nil;
        }
        [tokens addObject:tok];
        OBJC_RELEASE(tok);
    }
    return tokens;
}

@interface TokenParser : NSObject {
    NSArray *_tokens;
    NSUInteger _pos;
}
@property (nonatomic, copy) NSArray *tokens;
@property (nonatomic, assign) NSUInteger pos;
@end

@implementation TokenParser
@synthesize tokens = _tokens;
@synthesize pos = _pos;

#if !OBJC_ARC_ENABLED
- (void)dealloc {
    [_tokens release];
    [super dealloc];
}
#endif

- (ExprNode *)parseExprWithError:(EvalError *)err {
    if (self.pos >= self.tokens.count) {
        *err = EvalErrorSyntax;
        return nil;
    }
    NSString *tok = [self.tokens objectAtIndex:self.pos++];
    if ([tok isEqualToString:@")"]) {
        *err = EvalErrorSyntax;
        return nil;
    }
    if (![tok isEqualToString:@"("]) {
        if (isNumberToken(tok)) {
            const char *cstr = tok.UTF8String;
            char *endp = NULL;
            double v = strtod(cstr, &endp);
            if (endp != cstr + strlen(cstr)) {
                *err = EvalErrorSyntax;
                return nil;
            }
            ExprNode *node = [[ExprNode alloc] init];
            node.kind = ExprKindNum;
            node.num = v;
            return OBJC_AUTORELEASE(node);
        }
        if (isIdentToken(tok)) {
            ExprNode *node = [[ExprNode alloc] init];
            node.kind = ExprKindVar;
            node.name = tok;
            return OBJC_AUTORELEASE(node);
        }
        *err = EvalErrorSyntax;
        return nil;
    }

    if (self.pos >= self.tokens.count || [[self.tokens objectAtIndex:self.pos] isEqualToString:@")"]) {
        *err = EvalErrorSyntax;
        return nil;
    }
    NSString *head = [self.tokens objectAtIndex:self.pos++];

    if ([head isEqualToString:@"let"]) {
        if (self.pos >= self.tokens.count) {
            *err = EvalErrorSyntax;
            return nil;
        }
        NSString *varName = [self.tokens objectAtIndex:self.pos++];
        if (!isIdentToken(varName)) {
            *err = EvalErrorSyntax;
            return nil;
        }
        ExprNode *val = [self parseExprWithError:err];
        if (!val) {
            return nil;
        }
        ExprNode *body = [self parseExprWithError:err];
        if (!body) {
            return nil;
        }
        if (self.pos >= self.tokens.count || ![[self.tokens objectAtIndex:self.pos] isEqualToString:@")"]) {
            *err = EvalErrorSyntax;
            return nil;
        }
        self.pos++;
        ExprNode *node = [[ExprNode alloc] init];
        node.kind = ExprKindLet;
        node.name = varName;
        node.left = val;
        node.right = body;
        return OBJC_AUTORELEASE(node);
    }

    if ([head isEqualToString:@"call"]) {
        if (self.pos >= self.tokens.count) {
            *err = EvalErrorSyntax;
            return nil;
        }
        NSString *fnName = [self.tokens objectAtIndex:self.pos++];
        if (!isIdentToken(fnName)) {
            *err = EvalErrorSyntax;
            return nil;
        }
        NSMutableArray *args = [NSMutableArray array];
        while (self.pos < self.tokens.count && ![[self.tokens objectAtIndex:self.pos] isEqualToString:@")"]) {
            ExprNode *arg = [self parseExprWithError:err];
            if (!arg) {
                return nil;
            }
            [args addObject:arg];
        }
        if (self.pos >= self.tokens.count || ![[self.tokens objectAtIndex:self.pos] isEqualToString:@")"]) {
            *err = EvalErrorSyntax;
            return nil;
        }
        self.pos++;
        ExprNode *node = [[ExprNode alloc] init];
        node.kind = ExprKindCall;
        node.name = fnName;
        node.args = args;
        return OBJC_AUTORELEASE(node);
    }

    BOOL isNeg = [head isEqualToString:@"neg"];
    BOOL isAdd = [head isEqualToString:@"+"];
    BOOL isSub = [head isEqualToString:@"-"];
    BOOL isMul = [head isEqualToString:@"*"];
    BOOL isDiv = [head isEqualToString:@"/"];

    if (isNeg || isAdd || isSub || isMul || isDiv) {
        NSMutableArray *args = [NSMutableArray array];
        while (self.pos < self.tokens.count && ![[self.tokens objectAtIndex:self.pos] isEqualToString:@")"]) {
            ExprNode *arg = [self parseExprWithError:err];
            if (!arg) {
                return nil;
            }
            [args addObject:arg];
        }
        if (self.pos >= self.tokens.count || ![[self.tokens objectAtIndex:self.pos] isEqualToString:@")"]) {
            *err = EvalErrorSyntax;
            return nil;
        }
        self.pos++;

        if (isNeg) {
            if (args.count != 1) {
                *err = EvalErrorArity;
                return nil;
            }
            ExprNode *node = [[ExprNode alloc] init];
            node.kind = ExprKindNeg;
            node.left = [args objectAtIndex:0];
            return OBJC_AUTORELEASE(node);
        }

        if (args.count != 2) {
            *err = EvalErrorArity;
            return nil;
        }
        ExprNode *node = [[ExprNode alloc] init];
        node.kind = ExprKindBin;
        node.op = isAdd ? BinOpAdd : isSub ? BinOpSub : isMul ? BinOpMul : BinOpDiv;
        node.left = [args objectAtIndex:0];
        node.right = [args objectAtIndex:1];
        return OBJC_AUTORELEASE(node);
    }

    *err = EvalErrorSyntax;
    return nil;
}

@end

static double evalExpr(ExprNode *node, NSMutableArray *env, EvalError *err) {
    switch (node.kind) {
        case ExprKindNum:
            return node.num;
        case ExprKindVar: {
            for (NSInteger i = (NSInteger)env.count - 1; i >= 0; i--) {
                EnvBinding *binding = [env objectAtIndex:(NSUInteger)i];
                if ([binding.name isEqualToString:node.name]) {
                    return binding.value;
                }
            }
            *err = EvalErrorUnboundVar;
            return 0.0;
        }
        case ExprKindNeg: {
            double v = evalExpr(node.left, env, err);
            if (*err != EvalErrorNone) {
                return 0.0;
            }
            double out = -v;
            if (!isfinite(out)) {
                *err = EvalErrorDivZero;
                return 0.0;
            }
            return out;
        }
        case ExprKindBin: {
            double l = evalExpr(node.left, env, err);
            if (*err != EvalErrorNone) {
                return 0.0;
            }
            double r = evalExpr(node.right, env, err);
            if (*err != EvalErrorNone) {
                return 0.0;
            }
            double out = 0.0;
            if (node.op == BinOpAdd) {
                out = l + r;
            } else if (node.op == BinOpSub) {
                out = l - r;
            } else if (node.op == BinOpMul) {
                out = l * r;
            } else {
                if (r == 0.0) {
                    *err = EvalErrorDivZero;
                    return 0.0;
                }
                out = l / r;
            }
            if (!isfinite(out)) {
                *err = EvalErrorDivZero;
                return 0.0;
            }
            return out;
        }
        case ExprKindLet: {
            double val = evalExpr(node.left, env, err);
            if (*err != EvalErrorNone) {
                return 0.0;
            }
            EnvBinding *binding = [[EnvBinding alloc] init];
            binding.name = node.name;
            binding.value = val;
            [env addObject:binding];
            OBJC_RELEASE(binding);
            double res = evalExpr(node.right, env, err);
            [env removeLastObject];
            return res;
        }
        case ExprKindCall: {
            NSUInteger expected = 0;
            int fnId = -1;
            if ([node.name isEqualToString:@"abs"]) {
                expected = 1;
                fnId = 0;
            } else if ([node.name isEqualToString:@"min"]) {
                expected = 2;
                fnId = 1;
            } else if ([node.name isEqualToString:@"max"]) {
                expected = 2;
                fnId = 2;
            } else if ([node.name isEqualToString:@"pow"]) {
                expected = 2;
                fnId = 3;
            } else if ([node.name isEqualToString:@"clamp"]) {
                expected = 3;
                fnId = 4;
            } else {
                *err = EvalErrorUnknownFn;
                return 0.0;
            }
            if (node.args.count != expected) {
                *err = EvalErrorArity;
                return 0.0;
            }
            double vals[3] = {0.0, 0.0, 0.0};
            for (NSUInteger i = 0; i < expected; i++) {
                vals[i] = evalExpr([node.args objectAtIndex:i], env, err);
                if (*err != EvalErrorNone) {
                    return 0.0;
                }
            }
            double out = 0.0;
            if (fnId == 0) {
                out = fabs(vals[0]);
            } else if (fnId == 1) {
                out = fmin(vals[0], vals[1]);
            } else if (fnId == 2) {
                out = fmax(vals[0], vals[1]);
            } else if (fnId == 3) {
                out = pow(vals[0], vals[1]);
            } else {
                out = fmin(fmax(vals[0], vals[1]), vals[2]);
            }
            if (!isfinite(out)) {
                *err = EvalErrorDivZero;
                return 0.0;
            }
            return out;
        }
    }
    *err = EvalErrorSyntax;
    return 0.0;
}

static double evaluateLine(NSString *line, NSMutableArray *env, EvalError *err) {
    *err = EvalErrorNone;
    NSArray *tokens = tokenizeLine(line);
    if (!tokens) {
        *err = EvalErrorSyntax;
        return 0.0;
    }

    TokenParser *parser = OBJC_AUTORELEASE([[TokenParser alloc] init]);
    parser.tokens = tokens;
    parser.pos = 0;
    ExprNode *expr = [parser parseExprWithError:err];
    if (expr && parser.pos != tokens.count) {
        *err = EvalErrorSyntax;
        return 0.0;
    }
    if (!expr || *err != EvalErrorNone) {
        return 0.0;
    }

    [env removeAllObjects];
    return evalExpr(expr, env, err);
}
