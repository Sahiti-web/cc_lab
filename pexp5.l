%{
#include<stdio.h>
%}

%%
[a-z]   { printf("%c",yytext[0]-32);}
[A-Z]   { printf("%c",yytext[0]+32);}
.|\n    { printf("%c",yytext[0]);}
%%

int main(){
    printf("enter");
    yylex();
    return 0;

}
 int yywrap(){
    return 1;
 }
