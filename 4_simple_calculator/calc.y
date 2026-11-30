%{
#include <stdio.h>
#include <stdlib.h>
int yylex();
void yyerror(const char *s);
%}

%token NUMBER

%%
expr:
      expr '+' expr   { printf("Result = %d\n", $1 + $3); }
    | expr '-' expr   { printf("Result = %d\n", $1 - $3); }
    | expr '*' expr   { printf("Result = %d\n", $1 * $3); }
    | expr '/' expr   {
                        if ($3 == 0)
                            printf("Division by zero error\n");
                        else
                            printf("Result = %d\n", $1 / $3);
                      }
    | NUMBER
    ;
%%

void yyerror(const char *s) {
    printf("Invalid expression\n");
}

int main() {
    printf("Enter expression: ");
    yyparse();
    return 0;
}
