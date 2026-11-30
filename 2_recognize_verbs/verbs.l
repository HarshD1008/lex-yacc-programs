%{
#include <stdio.h>
#include <string.h>

char *verbs[] = {
    "run", "eat", "play", "write",
    "read", "dance", "sing", "sleep",
    "walk", "jump", "study", "drink"
};

int isVerb(char *word)
{
    int i;

    for(i = 0; i < 12; i++)
    {
        if(strcmp(word, verbs[i]) == 0)
            return 1;
    }

    return 0;
}
%}

%%
[a-zA-Z]+ {
    if(isVerb(yytext))
        printf("%s : Verb\n", yytext);
    else
        printf("%s : Not a verb\n", yytext);
}

[ \t\n]+  ;
.         ;
%%

int main()
{
    printf("Enter a sentence:\n");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}
