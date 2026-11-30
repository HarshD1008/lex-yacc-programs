%{
/*
 * Program 5: Lex program to count characters, words, and lines from multiple files.
 */
#include <stdio.h>
#include <stdlib.h>

int file_chars = 0;
int file_words = 0;
int file_lines = 0;

int total_chars = 0;
int total_words = 0;
int total_lines = 0;
%}

%%
\n              { file_lines++; file_chars++; }
[ \t]+          { file_chars += yyleng; }
[a-zA-Z0-9_]+   { file_words++; file_chars += yyleng; }
.               { file_chars++; }
%%

int yywrap(void) {
    return 1;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <file1> [file2] [file3] ...\n", argv[0]);
        printf("Please provide at least one input file as a command line argument.\n");
        return 1;
    }

    printf("\n%-25s %10s %10s %12s\n", "FILENAME", "LINES", "WORDS", "CHARACTERS");
    printf("---------------------------------------------------------------\n");

    int files_processed = 0;

    for (int i = 1; i < argc; i++) {
        FILE *fp = fopen(argv[i], "r");
        if (!fp) {
            fprintf(stderr, "Error: Could not open file '%s'\n", argv[i]);
            continue;
        }

        /* Reset counters for the current file */
        file_chars = 0;
        file_words = 0;
        file_lines = 0;

        /* Reinitialize Lex scanner for the new file */
        yyrestart(fp);
        yylex();
        fclose(fp);

        printf("%-25s %10d %10d %12d\n", argv[i], file_lines, file_words, file_chars);

        /* Accumulate totals */
        total_chars += file_chars;
        total_words += file_words;
        total_lines += file_lines;
        files_processed++;
    }

    if (files_processed > 1) {
        printf("---------------------------------------------------------------\n");
        printf("%-25s %10d %10d %12d\n", "TOTAL (All files)", total_lines, total_words, total_chars);
    }
    printf("===============================================================\n\n");

    return 0;
}
