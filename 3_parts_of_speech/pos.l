%{
#include <stdio.h>
%}

%%
"he"|"she"|"it"|"they"|"we"|"you"|"i" {
    printf("%s : PRONOUN\n", yytext);
}

"is"|"am"|"are"|"was"|"were"|"go"|"eat"|"play"|"run" {
    printf("%s : VERB\n", yytext);
}

"quickly"|"slowly"|"slowly"|"always"|"never" {
    printf("%s : ADVERB\n", yytext);
}

"good"|"bad"|"big"|"small"|"beautiful"|"red" {
    printf("%s : ADJECTIVE\n", yytext);
}

"in"|"on"|"at"|"under"|"with"|"from"|"to" {
    printf("%s : PREPOSITION\n", yytext);
}

"and"|"but"|"or"|"because" {
    printf("%s : CONJUNCTION\n", yytext);
}

"boy"|"girl"|"dog"|"cat"|"book"|"school"|"teacher" {
    printf("%s : NOUN\n", yytext);
}

[a-zA-Z]+ {
    printf("%s : OTHER\n", yytext);
}

[ \t\n.,!?]+ ;
. ;
%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter a sentence:\n");
    yylex();
    return 0;
}
