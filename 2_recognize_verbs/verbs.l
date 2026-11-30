%{
/*
 * Program 2: Lex program to recognize verbs in a given sentence.
 */
#include <stdio.h>
#include <string.h>

int verb_count = 0;
int non_verb_count = 0;
%}

%option caseless

%%
[\t ]+          ; /* Ignore whitespace */

is|am|are|was|were|be|being|been|do|does|did|done|will|would|shall|should|can|could|may|might|must|have|has|had|go|goes|went|gone|come|came|see|saw|seen|eat|ate|eaten|run|ran|walk|walked|write|wrote|written|read|play|played|sing|sang|dance|danced|speak|spoke|spoken|listen|watch|fly|flew|study|make|made|take|took|taken|give|gave|given|think|thought|know|knew|known {
    printf("%-20s -> VERB\n", yytext);
    verb_count++;
}

[a-zA-Z]+ {
    printf("%-20s -> NOT A VERB\n", yytext);
    non_verb_count++;
}

[.,!?;:]        ; /* Ignore punctuation */
\n              ; /* Ignore newlines */
.               ; /* Ignore any remaining stray characters */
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
        printf("Enter a sentence to analyze verbs (Press Ctrl+D / Ctrl+Z to finish):\n");
    }

    printf("\n%-20s    %s\n", "WORD", "CLASSIFICATION");
    printf("------------------------------------------\n");

    yylex();

    printf("------------------------------------------\n");
    printf("Total Verbs recognized: %d\n", verb_count);
    printf("Total Non-Verbs:        %d\n", non_verb_count);

    return 0;
}
