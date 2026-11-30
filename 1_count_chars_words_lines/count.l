%{
/*
 * Program 1: Lex program to count characters, words, lines, and sentences.
 */
#include <stdio.h>

int char_count = 0;
int word_count = 0;
int line_count = 0;
int sentence_count = 0;
%}

%%
\n              { line_count++; char_count++; }
[ \t]+          { char_count += yyleng; }
[.?!]           { sentence_count++; char_count++; }
[a-zA-Z0-9_]+   { word_count++; char_count += yyleng; }
.               { char_count++; }
%%

int yywrap(void) {
    return 1;
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        FILE *fp = fopen(argv[1], "r");
        if (!fp) {
            perror("Error opening file");
            return 1;
        }
        yyin = fp;
    } else {
        printf("Reading from standard input (Type text and press Ctrl+D / Ctrl+Z to finish):\n");
    }

    yylex();

    printf("\n========================================\n");
    printf("           FILE STATISTICS              \n");
    printf("========================================\n");
    printf(" Lines:      %d\n", line_count);
    printf(" Words:      %d\n", word_count);
    printf(" Characters: %d\n", char_count);
    printf(" Sentences:  %d\n", sentence_count);
    printf("========================================\n");

    return 0;
}
