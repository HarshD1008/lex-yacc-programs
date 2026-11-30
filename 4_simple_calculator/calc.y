%{
/*
 * Program 4: Yacc Parser for Simple Calculator (calc.y)
 * Evaluates arithmetic expressions with operator precedence and associativity.
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int yylex(void);
void yyerror(const char *s);
%}

%union {
    double dval;
}

%token <dval> NUMBER
%type <dval> exp

/* Precedence and associativity declarations (from lowest to highest) */
%left '+' '-'
%left '*' '/' '%'
%right '^'
%left UMINUS

%%
input:
    /* empty */
    | input line
    ;

line:
    '\n'
    | exp '\n'              { printf("= %g\n\n", $1); }
    | error '\n'            { yyerrok; printf("Please try again with a valid expression.\n\n"); }
    ;

exp:
    NUMBER                  { $$ = $1; }
    | exp '+' exp           { $$ = $1 + $3; }
    | exp '-' exp           { $$ = $1 - $3; }
    | exp '*' exp           { $$ = $1 * $3; }
    | exp '/' exp           {
                                if ($3 == 0.0) {
                                    yyerror("Runtime Error: Division by zero");
                                    $$ = 0;
                                } else {
                                    $$ = $1 / $3;
                                }
                            }
    | exp '%' exp           {
                                if ((long)$3 == 0) {
                                    yyerror("Runtime Error: Modulo by zero");
                                    $$ = 0;
                                } else {
                                    $$ = (long)$1 % (long)$3;
                                }
                            }
    | exp '^' exp           { $$ = pow($1, $3); }
    | '(' exp ')'           { $$ = $2; }
    | '-' exp %prec UMINUS  { $$ = -$2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main(void) {
    printf("=====================================================\n");
    printf("           LEX & YACC SIMPLE CALCULATOR              \n");
    printf("=====================================================\n");
    printf("Supported operations:\n");
    printf("  +  : Addition\n");
    printf("  -  : Subtraction\n");
    printf("  *  : Multiplication\n");
    printf("  /  : Division\n");
    printf("  %%  : Modulo (integer)\n");
    printf("  ^  : Exponentiation\n");
    printf("  () : Parenthesized expressions\n");
    printf("Type an expression and press [Enter] to calculate.\n");
    printf("Press [Ctrl + D] (Linux) or [Ctrl + Z] (Windows) to exit.\n");
    printf("-----------------------------------------------------\n");

    yyparse();
    return 0;
}
