%{
#include <stdio.h>

extern FILE *yyin;
extern int yyleng;
int yylex();
int yyerror(const char *s);

int ch = 0, words = 0, lines = 0;
%}

%%
input:
      input '\n'  { lines++; ch++; }
    | input ' '   { ch++; }
    | input 'w'   { words++; ch += yyleng; }
    | input 'c'   { ch++; }
    |
    ;
%%

int main(int argc, char *argv[])
{
    FILE *fp;
    int i;

    for(i = 1; i < argc; i++)
    {
        fp = fopen(argv[i], "r");

        if(fp == NULL)
        {
            printf("File not found\n");
            continue;
        }

        yyin = fp;
        yyparse();

        printf("\nFile: %s", argv[i]);
        printf("\nCharacters = %d", ch);
        printf("\nWords = %d", words);
        printf("\nLines = %d\n", lines);

        ch = words = lines = 0;
        fclose(fp);
    }
    return 0;
}

int yyerror(const char *s)
{
    return 0;
}
