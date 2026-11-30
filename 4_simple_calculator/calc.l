%{
/*
 * Program 4: Lexer for Simple Calculator (calc.l)
 * Tokenizes numbers, operators, and expressions.
 */
#include <stdio.h>
#include <stdlib.h>
#include "calc.tab.h"

extern YYSTYPE yylval;
%}

%%
[0-9]+(\.[0-9]+)?   {
                        yylval.dval = atof(yytext);
                        return NUMBER;
                    }

[ \t]               ; /* Ignore whitespace */
\n                  { return '\n'; }

"+"                 { return '+'; }
"-"                 { return '-'; }
"*"                 { return '*'; }
"/"                 { return '/'; }
"%"                 { return '%'; }
"^"                 { return '^'; }
"("                 { return '('; }
")"                 { return ')'; }

.                   { printf("Invalid character encountered: %s\n", yytext); }
%%

int yywrap(void) {
    return 1;
}
