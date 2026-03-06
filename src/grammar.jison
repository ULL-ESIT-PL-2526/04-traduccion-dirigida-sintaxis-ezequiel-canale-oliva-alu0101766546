/* Lexer */
%lex
%%
\s+                   { /* skip whitespace */ }
\/\/[^\n]*            { /* skip single-line comment */ }
[0-9]+                { return 'NUMBER'; }
[0-9]+\.[0-9]         { return 'NUMBER'; }
"**"                  { return 'OPPOW'; }
[-+]                  { return 'OPADD'; }
[*/]                  { return 'OPMU'; }
<<EOF>>               { return 'EOF'; }
.                     { return 'INVALID'; }
/lex

/* Parser */
/* Parser */
%start expressions
%token NUMBER, OPADD, OPMU, OPPOW
%%

expressions
    : expression EOF
        { return $expression; }
    ;

expression
    : expression OPADD term
        { $$ = operate($OPADD, $expression, $term); }
    | term
        { $$ = $term; }
    ;
expression
    : expression OPMU term
        { $$ = operate($OPMU, $expression, $term); }
    | term
        { $$ = $term; }
    ;
expression
    : expression OPPOW term
        { $$ = operate($OPPOW, $expression, $term); }
    | term
        { $$ = $term; }
    ;
term
    : term
        { $$ = operate(yytext); }
    ;
factor
    : NUMBER
        { $$ = Number(yytext); }
    ;
%%

function operate(op, left, right) {
    switch (op) {
        case '+': return left + right;
        case '-': return left - right;
        case '*': return left * right;
        case '/': return left / right;
        case '**': return Math.pow(left, right);
    }
}
