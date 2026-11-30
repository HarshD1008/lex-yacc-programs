%{
#include "y.tab.h"
%}

%%
\n        { return '\n'; }
[ \t]+    { return ' '; }
[^ \t\n]+ { return 'w'; }
.         { return 'c'; }
%%

int yywrap()
{
    return 1;
}
