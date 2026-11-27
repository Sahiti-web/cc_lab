%{
#include "y.tab.h"
#include <stdio.h>
%}

%%
"for"                   { return FOR; }
"++"                    { return INC; }
"--"                    { return DEC; }
"<="                    { return GE; }
">="                    { return SE; }
"=="                    { return EQ; }
[a-zA-Z][a-zA-Z0-9]*    { return ID; }
[0-9]+                  { return NUM; }
[ \t\n]                 {}
.                       { return yytext[0]; }
%%

int yywrap() {
    return 1;
}