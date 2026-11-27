%{
#include<stdio.h>
#include<stdlib.h>
int yylex();
int yyerror(char *s);

%}
%token NUM INC DEC ID FOR
%token GE SE EQ


%%
input   :   F    {printf("valid for loop");}
        ;
F       :   FOR '(' expr1 ';' expr2 ';' expr3 ')'
        ;
expr1   :   ID '=' NUM
        ;
expr2   :   ID '>' NUM
        |   ID '<' NUM
        |   ID  GE NUM
        |   ID  SE NUM
        |   ID  EQ NUM
        ;
expr3   :   ID INC
        |   ID DEC
        ;
%%

int main(){
    printf("enter for loop statement: ");
    yyparse();
    return 0;
}

int yyerror(char *s){
    printf("not a valid exp ");
    return 0;
}
