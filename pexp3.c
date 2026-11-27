%{
#include<stdio.h>
int count=0;
%}

%%
[aA][a-z A-Z]* {count++;}
.|\n {ECHO;}
%%

int main(){
    printf("enter: ");
    yylex();

    printf("freq of words starting with A is :%d\n",count);

    int yywrap(){
        return 1;
    }

}