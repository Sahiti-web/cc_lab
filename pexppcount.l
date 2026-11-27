%{
#include <stdio.h>
int kw = 0, id = 0, num = 0, op = 0, sym = 0;
%}
%%
int|float|char|double|if|else|while|for|return|void   { kw++; }
[a-zA-Z_][a-zA-Z0-9_]*                                { id++; }
[0-9]+(\.[0-9]+)?                                     { num++; }
"++"|"--"|"=="|"!="|"<="|">="|"&&"|"||"|[+\-*/%=<>!]  { op++; }
[;:,(){}\[\]]                                         { sym++; }
[ \t]                                                 {}
\n                                                    {
    printf("KW:%d ID:%d NUM:%d OP:%d SYM:%d Total:%d\n", kw, id, num, op, sym, kw+id+num+op+sym);
    return 0;
}
.                                                     {}
%%
int yywrap() { return 1; }
int main() { printf("Enter code: "); yylex(); return 0; }