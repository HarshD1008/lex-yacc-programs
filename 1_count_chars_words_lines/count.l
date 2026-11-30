%{
#include <stdio.h>

int characters = 0;
int words = 0;
int lines = 0;
int sentences = 0;
%}

%%
[ \t]+       { characters += yyleng; }

\n           {
                characters++;
                lines++;
             }

[^ \t\n.!?]+ {
                characters += yyleng;
                words++;
             }

[.!?]        {
                characters++;
                sentences++;
             }
%%

int main()
{
    printf("Enter the text (Ctrl+D to stop):\n");
    yylex();

    printf("\nCharacters = %d", characters);
    printf("\nWords = %d", words);
    printf("\nLines = %d", lines);
    printf("\nSentences = %d\n", sentences);

    return 0;
}

int yywrap()
{
    return 1;
}
