%{
#include <stdio.h>
#include<stdlib.h>
int yylex();
int yyerror(char *s);
%}

%token NUM;

%%
E:E'+'T|T;
T:T'*'F|F;
F:'(' E ')' | NUM;

%%

int yyerror(char *s){
    printf("invalid expression");
    exit(0);
}

int main(){
    printf("enter expression: ");
    yyparse();

    printf("valid expression");
    return 0;
}