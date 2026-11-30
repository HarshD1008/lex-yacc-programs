%{
#include "y.tab.h"
%}

%%
\n              { return '\n'; }
[ \t]+          { return ' '; }
[a-zA-Z0-9]+    { return 'w'; }
.               { return 'c'; }
%%

int yywrap()
{
    return 1;
}
