%{
/*
 * Program 3: Lex program to recognize multiple parts of speech
 * (Pronouns, Verbs, Adverbs, Adjectives, Prepositions, Conjunctions, Nouns).
 */
#include <stdio.h>

int count_pronoun = 0;
int count_verb = 0;
int count_adverb = 0;
int count_adjective = 0;
int count_preposition = 0;
int count_conjunction = 0;
int count_noun = 0;
int count_other = 0;
%}

%option caseless

%%
[\t ]+          ; /* Ignore whitespace */

    /* 1. Pronouns */
he|she|it|they|we|i|you|him|her|them|us|me|my|mine|your|yours|his|hers|its|their|theirs|our|ours|this|that|these|those|who|whom|whose|which|what {
    printf("%-18s : PRONOUN\n", yytext);
    count_pronoun++;
}

    /* 2. Verbs (Auxiliary, Modal, and Common Action verbs) */
is|am|are|was|were|be|being|been|do|does|did|done|will|would|shall|should|can|could|may|might|must|have|has|had|go|goes|went|gone|come|came|see|saw|seen|eat|ate|eaten|run|ran|walk|walked|write|wrote|written|read|play|played|sing|sang|dance|danced|speak|spoke|spoken|listen|watch|fly|flew|study|make|made|take|took|given|give|gave|think|thought|know|knew|work|worked|live|lived {
    printf("%-18s : VERB\n", yytext);
    count_verb++;
}

    /* 3. Adverbs (manner, degree, frequency, time) */
quickly|slowly|carefully|happily|easily|well|badly|very|quite|too|almost|always|never|often|sometimes|seldom|quietly|loudly|smoothly|clearly|daily|now|then|soon|already|yesterday|today|tomorrow {
    printf("%-18s : ADVERB\n", yytext);
    count_adverb++;
}

    /* 4. Adjectives */
good|bad|big|small|huge|tiny|happy|sad|beautiful|ugly|red|blue|green|yellow|black|white|dark|bright|tall|short|smart|clever|fast|slow|hot|cold|warm|cool|new|old|young|rich|poor|sweet|sour|heavy|light {
    printf("%-18s : ADJECTIVE\n", yytext);
    count_adjective++;
}

    /* 5. Prepositions */
in|on|at|to|from|with|without|by|under|over|above|below|between|among|through|into|onto|toward|towards|behind|beside|across|around|during|before|after|inside|outside {
    printf("%-18s : PREPOSITION\n", yytext);
    count_preposition++;
}

    /* 6. Conjunctions */
and|but|or|nor|so|yet|for|because|although|though|even|if|unless|while|since|whereas|whether {
    printf("%-18s : CONJUNCTION\n", yytext);
    count_conjunction++;
}

    /* 7. Common Nouns */
boy|girl|man|woman|child|children|dog|cat|bird|animal|person|people|teacher|student|doctor|engineer|apple|mango|food|water|book|pen|pencil|computer|laptop|phone|city|country|village|house|home|school|college|car|bus|train|tree|river|sun|moon|star|day|night|earth|sky {
    printf("%-18s : NOUN\n", yytext);
    count_noun++;
}

    /* 8. Fallback for other unrecognized words */
[a-zA-Z]+ {
    printf("%-18s : OTHER / UNRECOGNIZED WORD\n", yytext);
    count_other++;
}

[.,!?;:'"()\-–] ; /* Ignore punctuation marks */
\n              ; /* Ignore newlines */
.               ; /* Ignore any other characters */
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
        printf("Enter text to classify parts of speech (Press Ctrl+D / Ctrl+Z to finish):\n");
    }

    printf("\n%-18s : %s\n", "TOKEN", "PART OF SPEECH");
    printf("------------------------------------------\n");

    yylex();

    printf("------------------------------------------\n");
    printf("SUMMARY:\n");
    printf("  Pronouns:     %d\n", count_pronoun);
    printf("  Verbs:        %d\n", count_verb);
    printf("  Adverbs:      %d\n", count_adverb);
    printf("  Adjectives:   %d\n", count_adjective);
    printf("  Prepositions: %d\n", count_preposition);
    printf("  Conjunctions: %d\n", count_conjunction);
    printf("  Nouns:        %d\n", count_noun);
    printf("  Other Words:  %d\n", count_other);
    printf("------------------------------------------\n");

    return 0;
}
